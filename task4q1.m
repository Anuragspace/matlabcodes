sampling_freq = 1000; 
%high pass
fs_h = 1; 
fp_h = 4; 
rp_h = 0.01; 
rs_h = 40; 
%stop band
fp_s1 = 130; 
fp_s2 = 230; 
fs_s1 = 150; 
fs_s2 = 200; 
raw_signal = load('ecg2.dat'); 
raw_length = length(raw_signal); 
dur = raw_length / sampling_freq; 
t = 0:(1/sampling_freq):dur-(1/sampling_freq); 
%time domain
figure; 
subplot(2,1,1); 
plot(t,raw_signal); 
title("Time domain representation"); 
xlabel("Amplitude"); 
ylabel("Time"); 
%for magnitude spectrum
k = 0:2^14 -1 ; 
f = k * (1000/(2^14)); 
fft_sig = fft(raw_signal,2^14); 
subplot(2,1,2); 
plot(f,abs(fft_sig)); 
title("Magnitude spectrum"); 
xlabel("Frequency"); 
ylabel("Magnitude"); 
%butter worth high pass
wp_h = 2 * (fp_h / sampling_freq); 
ws_h = 2 * (fs_h / sampling_freq); 
[n_h ,wn_h] = cheb1ord(wp_h,ws_h,rp_h,rs_h); 
[b_h,a_h] = cheby1(n_h,rp_h,wn_h,'high'); 
[h_h,w_h] = freqz(b_h,a_h,2^14,'whole',sampling_freq); 
figure 
subplot(2,1,1); 
plot(w_h,abs(h_h)); 
xlabel("frequency"); 
ylabel("magnitude"); 
title("Maginitue spectrum of butter worth filter"); 
filterd_h = filter(b_h,a_h,raw_signal); 
filterd_fft = fft(filterd_h,2^14); 
subplot(2,1,2); 
plot(w_h,abs(filterd_fft)); 
xlabel("frequency"); 
ylabel("magnitude"); 
title("Magnitude spectrum of filterd signal high stop"); 
%butterworth filter band stop
fs_b = [fs_s1 fs_s2]; 
fp_b = [fp_s1 fp_s2]; 
ws_b = 2 * (fs_b / sampling_freq); 
wp_b = 2 * (fp_b / sampling_freq); 
[n_b ,wn_b] = cheb1ord(wp_b,ws_b,rp_h,rs_h); 
[b_b,a_b] = cheby1(n_b,rp_h,wn_b,'stop'); 
[h_b,w_b] = freqz(b_b,a_b,2^14,'whole',sampling_freq); 
figure 
subplot(2,1,1); 
plot(w_b,abs(h_b)); 
xlabel("frequency"); 
ylabel("magnitude"); 
title("Maginitue spectrum of butter worth filter band stop"); 
filterd_b = filter(b_b,a_b,raw_signal); 
filterd_fftb = fft(filterd_b,2^14); 
subplot(2,1,2); 
plot(w_b,abs(filterd_fftb)); 
xlabel("frequency"); 
ylabel("magnitude"); 
title("Magnitude spectrum of filterd signal band pass"); 
%combining them
h_final = h_b .* h_h; 
figure 
%subplot(2,1,1);
%plot(w_b,abs(h_final));
xlabel("frequency"); 
ylabel("magnitude"); 
title("combined response of both filters"); 
subplot(2,1,2); 
filterd_signal_final = fft_sig .* h_final ; 
filterd_signal = ifft(filterd_signal_final,2^14); 
filterd_signalc = filterd_signal(1:raw_length);
subplot(2,1,1); 
plot(t,raw_signal); 
xlabel("Frequency");
ylabel("Amplitude");
title("Raw Signal");
subplot(2,1,2); 
plot(t,filterd_signalc);
xlabel("Frequency");
ylabel("Amplitude");
title("Filtered Signal");