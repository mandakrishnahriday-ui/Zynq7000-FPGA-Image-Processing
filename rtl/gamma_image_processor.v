`timescale 1ns / 1ps

module gamma_image_processor(
    input  wire        clk,
    input  wire        rst,

    // Control
    input  wire        start,
    output reg         done,

    // BRAM Port B
    output reg         bram_en,
    output reg  [3:0]  bram_we,
    output reg  [31:0] bram_addr,
    output wire [31:0] bram_wrdata,
    input  wire [31:0] bram_rddata
);

    // ------------------------------------------------
    // Gamma correction for 4 pixels in one 32-bit word
    // ------------------------------------------------

    wire [7:0] pixel0_out;
    wire [7:0] pixel1_out;
    wire [7:0] pixel2_out;
    wire [7:0] pixel3_out;

    gamma_correction1 gamma0 (
        .pixil_in  (bram_rddata[7:0]),
        .pixil_out (pixel0_out)
    );

    gamma_correction1 gamma1 (
        .pixil_in  (bram_rddata[15:8]),
        .pixil_out (pixel1_out)
    );

    gamma_correction1 gamma2 (
        .pixil_in  (bram_rddata[23:16]),
        .pixil_out (pixel2_out)
    );

    gamma_correction1 gamma3 (
        .pixil_in  (bram_rddata[31:24]),
        .pixil_out (pixel3_out)
    );

    // Pack 4 corrected pixels into one 32-bit word
    assign bram_wrdata = {
        pixel3_out,
        pixel2_out,
        pixel1_out,
        pixel0_out
    };

    // ------------------------------------------------
    // FSM
    // ------------------------------------------------

    localparam IDLE  = 2'd0;
    localparam READ  = 2'd1;
    localparam WRITE = 2'd2;
    localparam DONE  = 2'd3;

    reg [1:0] state;

    // 16,384 words x 32 bits = 64 KB
    reg [13:0] word_count;

    always @(posedge clk) begin

        if (rst) begin

            state      <= IDLE;
            word_count <= 14'd0;

            bram_en    <= 1'b0;
            bram_we    <= 4'b0000;
            bram_addr  <= 32'd0;

            done       <= 1'b0;

        end

        else begin

            case (state)

                // ------------------------------------
                // IDLE
                // ------------------------------------
                IDLE: begin

                    bram_en <= 1'b0;
                    bram_we <= 4'b0000;
                    done    <= 1'b0;

                    if (start) begin

                        word_count <= 14'd0;
                        bram_addr  <= 32'd0;

                        bram_en <= 1'b1;

                        state <= READ;

                    end

                end


                // ------------------------------------
                // READ
                // ------------------------------------
                READ: begin

                    bram_en <= 1'b1;
                    bram_we <= 4'b0000;

                    state <= WRITE;

                end


                // ------------------------------------
                // WRITE
                // ------------------------------------
                WRITE: begin

                    bram_en <= 1'b1;
                    bram_we <= 4'b1111;

                    if (word_count == 14'd16383) begin

                        state <= DONE;

                    end

                    else begin

                        word_count <= word_count + 1'b1;

                        bram_addr <= word_count + 1'b1;

                        state <= READ;

                    end

                end


                // ------------------------------------
                // DONE
                // ------------------------------------
                DONE: begin

                    bram_en <= 1'b0;
                    bram_we <= 4'b0000;

                    done <= 1'b1;

                    state <= IDLE;

                end


                default: begin

                    state <= IDLE;

                end

            endcase

        end

    end

endmodule
