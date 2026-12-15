clc;
clear;
close all;

%% ============================================================
%  FPGA GAMMA CORRECTION - COMPLETE MATLAB IMPLEMENTATION
%  Input  : TASK1_2.jpg
%  Output : 256x256 enhanced grayscale image
% =============================================================


%% STEP 1: Read the original image

img = imread('C:\Users\vlsi\Downloads\TASK1_2.jpg');

disp('==========================================================');
disp('STEP 1: ORIGINAL IMAGE INFORMATION');
disp('==========================================================');

disp('Original image size:');
disp(size(img));

disp('Original image class:');
disp(class(img));


%% STEP 2: Convert RGB image to grayscale

if size(img,3) == 3
    gray_img = rgb2gray(img);
else
    gray_img = img;
end


%% STEP 3: Resize image to 256x256

gray_img = imresize(gray_img,[256 256]);

disp(' ');
disp('==========================================================');
disp('STEP 2: GRAYSCALE IMAGE INFORMATION');
disp('==========================================================');

disp('Grayscale image size:');
disp(size(gray_img));

disp('Grayscale image class:');
disp(class(gray_img));


%% Display input image

figure;
imshow(gray_img);
title('256x256 Grayscale Input Image');


%% STEP 4: Convert uint8 to double

X = double(gray_img);


%% STEP 5: Display ORIGINAL 256x256 intensity matrix

disp(' ');
disp('==========================================================');
disp('STEP 3: ORIGINAL 256x256 INTENSITY MATRIX');
disp('==========================================================');

disp(X);


%% Original minimum and maximum

original_min = min(X(:));
original_max = max(X(:));

fprintf('\nOriginal Minimum Intensity = %.0f\n', original_min);
fprintf('Original Maximum Intensity = %.0f\n', original_max);


%% ============================================================
% STEP 6: Test different gamma values
% ============================================================

gamma_values = 0.5:0.1:3.0;

contrast_values = zeros(size(gamma_values));
mean_values = zeros(size(gamma_values));
min_values = zeros(size(gamma_values));
max_values = zeros(size(gamma_values));


disp(' ');
disp('==========================================================');
disp('STEP 4: GAMMA VALUES AND CORRESPONDING RESULTS');
disp('==========================================================');

fprintf('\n');
fprintf(' Gamma       Mean       Contrast       Min       Max\n');
fprintf('------------------------------------------------------\n');


%% Gamma loop

for k = 1:length(gamma_values)

    gamma = gamma_values(k);

    % Gamma correction equation
    %
    % y(i,j) = 255 * (x(i,j)/255)^gamma

    Y = 255 * (X / 255).^gamma;


    %% Calculate parameters

    mean_values(k) = mean(Y(:));

    contrast_values(k) = std(Y(:));

    min_values(k) = min(Y(:));

    max_values(k) = max(Y(:));


    %% Display result for this gamma

    fprintf(' %.1f      %8.2f      %8.2f      %5.2f     %5.2f\n', ...
        gamma, ...
        mean_values(k), ...
        contrast_values(k), ...
        min_values(k), ...
        max_values(k));

end


%% ============================================================
% STEP 7: Create result table
% ============================================================

results_table = table( ...
    gamma_values', ...
    mean_values', ...
    contrast_values', ...
    min_values', ...
    max_values', ...
    'VariableNames', ...
    {'Gamma','MeanIntensity','Contrast','Minimum','Maximum'});


disp(' ');
disp('==========================================================');
disp('COMPLETE GAMMA RESULT TABLE');
disp('==========================================================');

disp(results_table);


%% ============================================================
% STEP 8: Find gamma with maximum contrast
% ============================================================

[max_contrast, index] = max(contrast_values);

best_gamma = gamma_values(index);


fprintf('\n');
fprintf('==========================================================\n');
fprintf('BEST GAMMA RESULT\n');
fprintf('==========================================================\n');

fprintf('Best Gamma = %.1f\n', best_gamma);
fprintf('Maximum Contrast = %.4f\n', max_contrast);

fprintf('Mean Intensity at Best Gamma = %.4f\n', ...
    mean_values(index));

fprintf('Minimum Intensity at Best Gamma = %.4f\n', ...
    min_values(index));

fprintf('Maximum Intensity at Best Gamma = %.4f\n', ...
    max_values(index));


%% ============================================================
% STEP 9: Apply BEST gamma to entire 256x256 image
% ============================================================

enhanced_img_double = ...
    255 * (X / 255).^best_gamma;


%% Display COMPLETE 256x256 matrix after gamma correction

disp(' ');
disp('==========================================================');
fprintf('STEP 5: COMPLETE 256x256 GAMMA-CORRECTED MATRIX\n');
fprintf('Gamma = %.1f\n', best_gamma);
disp('==========================================================');

disp(enhanced_img_double);


%% Minimum and maximum after gamma correction

gamma_min = min(enhanced_img_double(:));
gamma_max = max(enhanced_img_double(:));

fprintf('\nGamma Corrected Minimum = %.4f\n', gamma_min);
fprintf('Gamma Corrected Maximum = %.4f\n', gamma_max);


%% ============================================================
% STEP 10: Normalize gamma corrected image to 0-255
% ============================================================

if gamma_max ~= gamma_min

    normalized_img = 255 * ...
        (enhanced_img_double - gamma_min) ...
        / (gamma_max - gamma_min);

else

    normalized_img = enhanced_img_double;

end


%% Display COMPLETE normalized 256x256 matrix

disp(' ');
disp('==========================================================');
disp('STEP 6: COMPLETE NORMALIZED 256x256 MATRIX');
disp('==========================================================');

disp(normalized_img);


%% Minimum and maximum after normalization

normalized_min = min(normalized_img(:));
normalized_max = max(normalized_img(:));

fprintf('\nNormalized Minimum = %.4f\n', normalized_min);
fprintf('Normalized Maximum = %.4f\n', normalized_max);


%% ============================================================
% STEP 11: Convert to uint8
% ============================================================

final_img = uint8(round(normalized_img));


%% ============================================================
% STEP 12: Display FINAL 256x256 matrix
% ============================================================

disp(' ');
disp('==========================================================');
disp('STEP 7: FINAL 256x256 UINT8 MATRIX');
disp('==========================================================');

disp(final_img);


%% Final minimum and maximum

final_min = min(final_img(:));
final_max = max(final_img(:));

fprintf('\nFinal Minimum Intensity = %d\n', final_min);
fprintf('Final Maximum Intensity = %d\n', final_max);


%% ============================================================
% STEP 13: Display enhanced image
% ============================================================

figure;
imshow(final_img);

title(sprintf( ...
    'Enhanced Image - Best Gamma = %.1f', ...
    best_gamma));


%% ============================================================
% STEP 14: Display original and enhanced images together
% ============================================================

figure;

subplot(1,2,1);
imshow(gray_img);
title('Original 256x256 Image');

subplot(1,2,2);
imshow(final_img);
title(sprintf('Enhanced Image - Gamma = %.1f',best_gamma));


%% ============================================================
% STEP 15: Gamma vs Contrast graph
% ============================================================

figure;

plot(gamma_values, ...
     contrast_values, ...
     '-o');

grid on;

xlabel('Gamma');
ylabel('Contrast (Standard Deviation)');

title('Gamma vs Contrast');


%% Mark best gamma

hold on;

plot(best_gamma, ...
     max_contrast, ...
     'ro', ...
     'MarkerSize',10, ...
     'LineWidth',2);

hold off;


%% ============================================================
% STEP 16: Gamma vs Mean Intensity
% ============================================================

figure;

plot(gamma_values, ...
     mean_values, ...
     '-o');

grid on;

xlabel('Gamma');
ylabel('Mean Intensity');

title('Gamma vs Mean Intensity');


%% ============================================================
% STEP 17: Histogram of original image
% ============================================================

figure;

imhist(gray_img);

title('Histogram of Original Grayscale Image');


%% ============================================================
% STEP 18: Histogram of enhanced image
% ============================================================

figure;

imhist(final_img);

title(sprintf( ...
    'Histogram of Enhanced Image - Gamma = %.1f', ...
    best_gamma));


%% ============================================================
% STEP 19: Save enhanced image
% ============================================================

output_path = ...
    'C:\Users\vlsi\Downloads\gamma_enhanced_256x256.png';

imwrite(final_img,output_path);


%% ============================================================
% STEP 20: FINAL SUMMARY
% ============================================================

disp(' ');
disp('==========================================================');
disp('FINAL SUMMARY');
disp('==========================================================');

fprintf('Input Image Size       = %d x %d\n', ...
    size(gray_img,1), size(gray_img,2));

fprintf('Input Image Class      = %s\n', ...
    class(gray_img));

fprintf('Best Gamma             = %.1f\n', ...
    best_gamma);

fprintf('Maximum Contrast       = %.4f\n', ...
    max_contrast);

fprintf('Original Minimum       = %.0f\n', ...
    original_min);

fprintf('Original Maximum       = %.0f\n', ...
    original_max);

fprintf('Gamma Corrected Min    = %.4f\n', ...
    gamma_min);

fprintf('Gamma Corrected Max    = %.4f\n', ...
    gamma_max);

fprintf('Final Minimum          = %d\n', ...
    final_min);

fprintf('Final Maximum          = %d\n', ...
    final_max);

fprintf('Final Image Size       = %d x %d\n', ...
    size(final_img,1), size(final_img,2));

fprintf('Final Image Class      = %s\n', ...
    class(final_img));

fprintf('\nEnhanced image saved at:\n');
fprintf('%s\n',output_path);

disp('==========================================================');
disp('MATLAB PROCESS COMPLETE');
disp('==========================================================');
%% STEP 15: Export pixel values for Vivado

% Open file for writing
fileID = fopen('C:\Users\vlsi\Downloads\input_pixels.mem', 'w');

% Write all 65536 pixels as 8-bit hexadecimal values
for i = 1:256
    for j = 1:256
        fprintf(fileID, '%02X\n', gray_img(i,j));
    end
end

% Close file
fclose(fileID);

fprintf('\nPixel data exported successfully!\n');
fprintf('Total pixels = %d\n', 256*256);
fprintf('File = input_pixels.mem\n');
gamma = 0.8;

inputs = [151 155 167 126 40];

outputs = uint8(255 * (double(inputs)/255).^gamma);

disp(outputs)
% Convert input_pixels.mem to COE format

mem = fopen('C:\Users\vlsi\Downloads\input_pixels.mem', 'r');
data = textscan(mem, '%s');
fclose(mem);

coe = fopen('C:\Users\vlsi\Downloads\input_pixels.coe', 'w');

fprintf(coe, 'memory_initialization_radix=16;\n');
fprintf(coe, 'memory_initialization_vector=\n');

for k = 1:length(data{1})
    fprintf(coe, '%s', data{1}{k});
    
    if k < length(data{1})
        fprintf(coe, ',\n');
    else
        fprintf(coe, ';\n');
    end
end

fclose(coe);

disp('input_pixels.coe created successfully');