`timescale 1ns / 1ps

module gamma_fpga_top(
    input  [7:0] SW,
    output [7:0] LED
);

    gamma_correction1 gamma_inst (
        .pixil_in  (SW),
        .pixil_out (LED)
    );

endmodule
