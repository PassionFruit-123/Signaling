#include <stdio.h>
#include <string.h>
#include "lwip/err.h"
#include "lwip/tcp.h"
#include "xil_printf.h"


#include "pl_bram_rd.h"
#include "xbram.h"

#define PL_BRAM_BASE        XPAR_PL_BRAM_RD_0_S00_AXI_BASEADDR   //PL_RAM_RD基地址
#define PS_BRAM_START       PL_BRAM_RD_S00_AXI_SLV_REG0_OFFSET   //RAM读开始寄存器地址
#define PS_BRAM_START_ADDR  PL_BRAM_RD_S00_AXI_SLV_REG1_OFFSET   //RAM起始寄存器地址
#define PS_BRAM_LEN         PL_BRAM_RD_S00_AXI_SLV_REG2_OFFSET   //PL读RAM的深度

#define PL_BRAM_START       PL_BRAM_RD_S00_AXI_SLV_REG4_OFFSET  // 我们轮询的PL数据就绪标志
#define PL_BRAM_START_ADDR  PL_BRAM_RD_S00_AXI_SLV_REG5_OFFSET   // RAM起始寄存器地址
#define PL_BRAM_LEN         PL_BRAM_RD_S00_AXI_SLV_REG6_OFFSET   // PL读RAM的深度

#define START_ADDR          0  //RAM起始地址 范围:0~1023
#define BRAM_DATA_BYTE      4  //BRAM数据字节个数
#define MAX_LEN 20000
u32 pl_len,pl_startAddr;

u8 start_update_flag = 0;
u32 rxbuffer[MAX_LEN];
u32 plbuffer[MAX_LEN];
u32 total_bytes = 0;
u32 frame_counter = 0;  // 回传帧数计数器
u32 sequence_frame_counter = 0;  // 特定序列帧数计数器
struct tcp_pcb *c_pcb;
char *pData;

// 检测目标序列函数 (保持不变)
int detect_target_sequence(u8 *data, u32 data_len) {
    u8 target_sequence[] = {0x1A, 0xB2, 0x4C, 0xD8, 0x00, 0x00, 0x00, 0xBC, 0xA2, 0x45};
    u32 seq_len = sizeof(target_sequence);

    if (data_len < seq_len) return 0;

    for (u32 i = 0; i <= data_len - seq_len; i++) {
        if (memcmp(&data[i], target_sequence, seq_len) == 0) {
            return 1;
        }
    }
    return 0;
}

// PS向BRAM写数据函数 (保持不变)
void str_wr_bram(int recvlen)
{
    int i=0,wr_cnt = 0;
    for(i = BRAM_DATA_BYTE*START_ADDR ; i < BRAM_DATA_BYTE*START_ADDR + recvlen ;
            i += BRAM_DATA_BYTE){
        XBram_WriteReg(XPAR_BRAM_0_BASEADDR,i,rxbuffer[wr_cnt]);
        wr_cnt++;
    }
    PL_BRAM_RD_mWriteReg(PL_BRAM_BASE, PS_BRAM_LEN , recvlen) ;
    PL_BRAM_RD_mWriteReg(PL_BRAM_BASE, PS_BRAM_START_ADDR, BRAM_DATA_BYTE*START_ADDR) ;
    PL_BRAM_RD_mWriteReg(PL_BRAM_BASE, PS_BRAM_START , 1) ;
    PL_BRAM_RD_mWriteReg(PL_BRAM_BASE, PS_BRAM_START , 0) ;
}


// PS从BRAM读数据函数 (保持不变)
void str_rd_bram()
{
    int i=0;
    memset(plbuffer, 0, MAX_LEN * sizeof(u32));
	pl_len = PL_BRAM_RD_mReadReg(PL_BRAM_BASE, PL_BRAM_LEN);
	pl_startAddr = PL_BRAM_RD_mReadReg(PL_BRAM_BASE, PL_BRAM_START_ADDR);

	for(i = pl_startAddr ; i < pl_startAddr + pl_len ; i += BRAM_DATA_BYTE){
		plbuffer[i/BRAM_DATA_BYTE] = XBram_ReadReg(XPAR_BRAM_0_BASEADDR,i);
	}
}

// =================================================================================
// ===                        MODIFIED FUNCTION: transfer_data                     ===
// =================================================================================
//
// 职责:
//   此函数负责检查PL是否已准备好数据，并将其通过TCP发送出去。
//
// 改进说明:
// 1. **防止丢帧**: 之前的逻辑是，如果TCP发送缓冲区满，则直接放弃当前数据帧。
//    新逻辑改为：首先检查缓冲区，只有当空间足够时，才从BRAM中读取数据。如果空间不足，
//    则不读取也不清除PL的标志位，等待下一次轮询时重试。这确保了数据不会因为网络暂时拥堵而被丢弃。
// 2. **可靠握手**: 在从BRAM成功读取数据后，立即向PL的控制寄存器写入0，
//    即`PL_BRAM_RD_mWriteReg(PL_BRAM_BASE, PL_BRAM_START, 0)`。
//    这清除了PL的"数据就绪"标志，相当于告诉PL：“数据我已取走，你可以准备下一帧了”。
//    这是一个完整、可靠的“请求-确认”握手流程。
// 3. **优化流程**: 将数据长度的读取(`PL_BRAM_RD_mReadReg(..., PL_BRAM_LEN)`)
//    提前，以便在读取整个数据块之前就能知道需要多少TCP缓冲区空间。
//
int transfer_data()
{
    err_t err;

    // 步骤 1: 检查PL是否有数据准备好 (轮询硬件标志位)
    if(PL_BRAM_RD_mReadReg(PL_BRAM_BASE, PL_BRAM_START) == 1)
    {
        // 步骤 2: (新) 在读取BRAM数据之前，先获取数据长度
        pl_len = PL_BRAM_RD_mReadReg(PL_BRAM_BASE, PL_BRAM_LEN);

        // 如果pl_len为0或异常大，可能是一个无效帧，直接清除标志位并返回
        if (pl_len == 0 || pl_len > (MAX_LEN * sizeof(u32))) {
            PL_BRAM_RD_mWriteReg(PL_BRAM_BASE, PL_BRAM_START, 0); // 清除无效帧标志
            return 0;
        }

        // 步骤 3: (关键改进) 先检查TCP发送缓冲区空间，再决定是否从BRAM读取
        if (tcp_sndbuf(c_pcb) > pl_len) {
            // 步骤 4: 缓冲区空间足够，执行完整的 "读取 -> 清除标志 -> 发送" 流程

            // 从BRAM读取数据到 plbuffer
            str_rd_bram();

            // 步骤 5: (重要) 读取数据后，立即清除PL的标志位，完成握手
            PL_BRAM_RD_mWriteReg(PL_BRAM_BASE, PL_BRAM_START, 0);

            // 禁用Nagle算法，确保数据能被立即发送
            tcp_nagle_disable(c_pcb);

            // --- 你原有的序列检测和计数逻辑保持不变 ---
            u8 *frame_data = (u8 *)plbuffer;
            int sequence_detected = detect_target_sequence(frame_data, pl_len);

            if (sequence_detected) {
                sequence_frame_counter++;
                // 如果需要频繁打印，可以取消下面这行的注释
                if(sequence_frame_counter % 10000 ==0 )
                {
                    xil_printf("Detected target sequence. Total sequence frames: %d\r\n", sequence_frame_counter);
                }
            }

            // 将数据写入TCP发送缓冲区
            // 使用 TCP_WRITE_FLAG_COPY 确保lwIP会复制数据，因为plbuffer马上可能被新数据覆盖
            err = tcp_write(c_pcb, plbuffer, pl_len, TCP_WRITE_FLAG_COPY);
            if (err != ERR_OK) {
                xil_printf("tcp_server: Error on tcp_write: %d\r\n", err);
            } else {
                // 触发TCP协议栈发送数据
                err = tcp_output(c_pcb);
                if (err != ERR_OK) {
                    xil_printf("tcp_server: Error on tcp_output: %d\r\n", err);
                } else {
                    frame_counter++; // 发送成功，帧计数器+1
                    // 如果需要频繁打印，可以取消下面这行的注释
                    if(frame_counter % 10000 == 0)
                    {
                        xil_printf("Frame sent. Total frames: %d\r\n", frame_counter);
                    }
                }
            }
        } else {
            // 缓冲区空间不足，本次循环什么都不做。
            // 由于没有清除 PL_BRAM_START 标志，下次主循环调用此函数时会再次检测到这同一帧数据。
            // 这就实现了“等待重试”的效果，避免了丢帧。
            // xil_printf("no space in tcp_sndbuf, retrying...\r\n");
        }
    }
    return 0;
}


// 接收回调函数 (保持不变)
static err_t recv_callback(void *arg, struct tcp_pcb *tpcb, struct pbuf *p, err_t err)
{
	struct pbuf *q;
    if (!p) {
        tcp_close(tpcb);
        tcp_recv(tpcb, NULL);
        xil_printf("tcp connection closed\r\n");
        return ERR_OK;
    }
    memset(rxbuffer, 0, MAX_LEN * sizeof(u32));

    q = p;

	while (q->tot_len != q->len) {
		memcpy(&rxbuffer[total_bytes/sizeof(u32)], q->payload, q->len);
		total_bytes += q->len;
		q = q->next;
	}

	memcpy(&rxbuffer[total_bytes/sizeof(u32)], q->payload, q->len);
	total_bytes += q->len;
	tcp_recved(tpcb, p->tot_len);
	str_wr_bram(total_bytes);

	total_bytes=0;
	pbuf_free(p);
    return ERR_OK;
}


// 连接接受回调函数 (保持不变)
err_t accept_callback(void *arg, struct tcp_pcb *newpcb, err_t err)
{
    xil_printf("tcp_server: Connection Accepted\r\n");
    c_pcb = newpcb;
    tcp_recv(c_pcb, recv_callback);
    tcp_arg(c_pcb, NULL);

    return ERR_OK;
}

// 应用启动函数 (保持不变, 注释掉了qspi_init的调用)
int start_application()
{
    struct tcp_pcb *pcb;
    err_t err;

    /*
    // Qspi初始化代码似乎与TCP服务器功能无关，如果不需要可以移除
    err = qspi_init();
    if (err != XST_SUCCESS) {
        xil_printf("QSPI init Failed\r\n");
        return XST_FAILURE;
    }
    xil_printf("Successfully init QSPI\r\n");
    */

    pcb = tcp_new_ip_type(IPADDR_TYPE_ANY);
    if (!pcb) {
        xil_printf("Error creating PCB. Out of Memory\n\r");
        return -1;
    }

    err = tcp_bind(pcb, IP_ANY_TYPE, 6789);
    if (err != ERR_OK) {
        xil_printf("Unable to bind to port %d: err = %d\n\r", 6789, err);
        return -2;
    }

    tcp_arg(pcb, NULL);

    pcb = tcp_listen(pcb);
    if (!pcb) {
        xil_printf("Out of memory while tcp_listen\n\r");
        return -3;
    }

    tcp_accept(pcb, accept_callback);

    xil_printf("TCP server started @ port %d\n\r", 6789);

    return 0;
}
