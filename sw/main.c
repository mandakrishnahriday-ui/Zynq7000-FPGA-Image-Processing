#include <stdio.h>
#include "platform.h"
#include "xil_printf.h"
#include "xil_io.h"
#include "xparameters.h"
#include "xgpio.h"

// Update these base addresses from xparameters.h in Vitis if needed
#define BRAM_BASE_ADDR   XPAR_AXI_BRAM_CTRL_0_S_AXI_BASEADDR
#define GPIO_DEVICE_ID   XPAR_AXI_GPIO_0_DEVICE_ID

#define IMAGE_WIDTH      256
#define IMAGE_HEIGHT     256
#define TOTAL_PIXELS     (IMAGE_WIDTH * IMAGE_HEIGHT) // 65,536 bytes
#define TOTAL_WORDS      (TOTAL_PIXELS / 4)           // 16,384 32-bit words

int main() {
    init_platform();
    XGpio gpio;

    xil_printf("--- Zynq-7000 Hardware Gamma Correction Accelerator ---\r\n");

    // Initialize AXI GPIO (Channel 1 = start [out], Channel 2 = done [in])
    if (XGpio_Initialize(&gpio, GPIO_DEVICE_ID) != XST_SUCCESS) {
        xil_printf("ERROR: AXI GPIO Initialization Failed!\r\n");
        return XST_FAILURE;
    }
    XGpio_SetDataDirection(&gpio, 1, 0x0); // Channel 1: Output (start)
    XGpio_SetDataDirection(&gpio, 2, 0x1); // Channel 2: Input  (done)

    // 1. Load packed 32-bit pixel words into Shared BRAM (Port A)
    xil_printf("Loading 16,384 32-bit words (65,536 pixels) into BRAM...\r\n");
    for (u32 i = 0; i < TOTAL_WORDS; i++) {
        // Example test pattern packing 4 8-bit pixels per 32-bit word
        u8 p0 = (i * 4 + 0) & 0xFF;
        u8 p1 = (i * 4 + 1) & 0xFF;
        u8 p2 = (i * 4 + 2) & 0xFF;
        u8 p3 = (i * 4 + 3) & 0xFF;
        u32 packed_word = (p3 << 24) | (p2 << 16) | (p1 << 8) | p0;
        Xil_Out32(BRAM_BASE_ADDR + (i * 4), packed_word);
    }

    // 2. Trigger Hardware Accelerator FSM (start = 1 -> 0)
    xil_printf("Starting PL Gamma Image Processor...\r\n");
    XGpio_DiscreteWrite(&gpio, 1, 1);
    XGpio_DiscreteWrite(&gpio, 1, 0);

    // 3. Poll 'done' signal from PL
    while ((XGpio_DiscreteRead(&gpio, 2) & 0x1) == 0);
    xil_printf("Hardware processing complete!\r\n");

    // 4. Read back sample gamma-corrected words from BRAM
    for (u32 i = 0; i < 4; i++) {
        u32 out_word = Xil_In32(BRAM_BASE_ADDR + (i * 4));
        xil_printf("Word[%lu] = 0x%08lX\r\n", i, out_word);
    }

    cleanup_platform();
    return 0;
}
