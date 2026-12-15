`timescale 1ns / 1ps

module gamma_correction1a_tb;

    // Image parameters
    parameter IMAGE_SIZE = 65536;   // 256 x 256

    // Memory for input image
    reg [7:0] input_memory [0:IMAGE_SIZE-1];

    // Pixel input/output
    reg  [7:0] pixil_in;
    wire [7:0] pixil_out;

    // File handling
    integer i;
    integer output_file;

    // Instantiate DUT
    gamma_correction1 uut (
        .pixil_in  (pixil_in),
        .pixil_out (pixil_out)
    );

    initial begin

        // Read input pixel memory
        $readmemh("input_pixels.mem", input_memory);

        // Open output file in WRITE mode
        // This overwrites the old gamma_output.mem
        output_file = $fopen("gamma_output.mem", "w");

        if (output_file == 0) begin
            $display("ERROR: Could not open gamma_output.mem");
            $finish;
        end

        // Process every pixel
        for (i = 0; i < IMAGE_SIZE; i = i + 1) begin

            pixil_in = input_memory[i];

            #10;

            // Print input and output
            $display("Pixel %0d : Input = %3d   Output = %3d",
                     i, pixil_in, pixil_out);

            // Write output pixel as hexadecimal
            $fwrite(output_file, "%02h\n", pixil_out);

        end

        // Close output file
        $fclose(output_file);

        $display("--------------------------------");
        $display("All %0d pixels processed.", IMAGE_SIZE);
        $display("gamma_output.mem generated.");
        $display("--------------------------------");

        $finish;
    end

endmodule
