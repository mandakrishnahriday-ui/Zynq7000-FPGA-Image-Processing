clc;
clear;
close all;

rows = 256;
cols = 256;

%% 1. Load Verilog Simulation Output (gamma_output.mem)
verilog_mem_path = 'gamma_output.mem'; % Update path if running outside sim folder
fid = fopen(verilog_mem_path, 'r');
if fid == -1
    error('Unable to open gamma_output.mem. Check the file path.');
end
data = textscan(fid, '%s');
fclose(fid);

verilog_pixels = uint8(hex2dec(data{1}));
verilog_img = reshape(verilog_pixels, [cols rows])';

%% 2. Load Input Image & Compute MATLAB Reference (Gamma = 0.8)
input_mem_path = 'input_pixels.mem';
fid_in = fopen(input_mem_path, 'r');
data_in = textscan(fid_in, '%s');
fclose(fid_in);

input_pixels = uint8(hex2dec(data_in{1}));
input_img = reshape(input_pixels, [cols rows])';

gamma = 0.8;
matlab_img = uint8(round(255 * (double(input_img) / 255).^gamma));

%% 3. Compute Hardware vs. Software Error Metrics
abs_diff = imabsdiff(matlab_img, verilog_img);
max_err = max(abs_diff(:));
mse_err = mean((double(matlab_img(:)) - double(verilog_img(:))).^2);

fprintf('Max Pixel Difference (MATLAB vs Verilog) = %d\n', max_err);
fprintf('Mean Squared Error (MSE)                 = %.6f\n', mse_err);

%% 4. Side-by-Side Comparison Plot
figure('Name', 'Hardware vs Software Comparison');
subplot(1,3,1);
imshow(input_img);
title('Input - 256x256 Grayscale');

subplot(1,3,2);
imshow(matlab_img);
title('MATLAB Gamma = 0.8');

subplot(1,3,3);
imshow(verilog_img);
title('Verilog Gamma Output');

%% 5. Absolute Difference Map (All-Black = Bit-Exact Match)
figure('Name', 'Difference Map');
imshow(abs_diff, [0 255]);
title('Difference: MATLAB vs Verilog');

imwrite(verilog_img, 'verilog_gamma_output.png');
disp('Verification complete!');
