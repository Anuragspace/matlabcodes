% Given sequences
x = [1, 4, 3, 2, 1, 0];
h = [0, -1, 2];

% Circular convolution for N = 8 using conv function
N = 8;
circular_convolution_N8_conv = conv(x, h, N);

% Circular convolution for N = 6 using conv function
N = 6;
circular_convolution_N6_conv = conv(x, h, N);

% Circular convolution for N = 3 using conv function
N = 3;
circular_convolution_N3_conv = conv(x, h, N);

% Circular convolution for N = 8 using cconv function
N = 8;
circular_convolution_N8_cconv = cconv(x, h, N);

% Circular convolution for N = 6 using cconv function
N = 6;
circular_convolution_N6_cconv = cconv(x, h, N);

% Circular convolution for N = 3 using cconv function
N = 3;
circular_convolution_N3_cconv = cconv(x, h, N);

% Display the results
disp('Circular Convolution for N = 8 using conv function:');
disp(circular_convolution_N8_conv);
disp('Circular Convolution for N = 6 using conv function:');
disp(circular_convolution_N6_conv);
disp('Circular Convolution for N = 3 using conv function:');
disp(circular_convolution_N3_conv);
disp('Circular Convolution for N = 8 using cconv function:');
disp(circular_convolution_N8_cconv);
disp('Circular Convolution for N = 6 using cconv function:');
disp(circular_convolution_N6_cconv);
disp('Circular Convolution for N = 3 using cconv function:');
disp(circular_convolution_N3_cconv);
