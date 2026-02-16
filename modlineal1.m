
close all;
% Practica 1 ejercicio 1
t0=0.15;
dt=0.0001;
t=-0.05:dt:t0;
Fs=10000;
ts=1/Fs;
A=1;
%señal mensaje
m=(t<=(t0/3) & t>=0).*1 - ((t0/3)<t & t<=2*t0/3 ).*2 ;
fm=250;
%señal portadora
c=cos(500*pi*t);
%señal modulada
s=m.*c;
%codigo
pm=A^2/2;
py=var(s);
longitud_m=length(m);
%ruido
SNR=1000;
snr=10^(SNR/10);
pn=py/snr;
sigma_n=sqrt(pn);
n=sigma_n*rand(1,longitud_m);
s=s+n;%señal con ruido, cambie s por r
%codigo 
%espectro de magnitud de m(t)
mw=fft(m);

df=Fs/length(mw);
f=-Fs/2:df:Fs/2-df;
%espectro de magnitud de s(t)
sw=fft(s);

%potencia de s(t)
p=1/t0*cumsum(abs(s).^2);
%demodulacion
r=s.*c;
dem=fft(s.*c);

%filtro

filtro=sinc(300*t)*300;
n=length(mw)-1;
recuperacion=conv(r,filtro,'same')*dt;
recfrec=fft(recuperacion);



%graficas
figure(1);
plot(t,s);
title("señal modulada");


figure(2);
subplot(2,1,1);
plot(f,fftshift(fm*abs(mw)/n)*ts);
title("espectro de m(t)");
subplot(2,1,2);
plot(f,fftshift(fm*abs(sw)/n)*ts);
title("espectro de s(t)");


figure(3);
plot(t,p);
title("potencia de s(t)");


figure(4);
subplot(4,1,1);
plot(f,fftshift(abs(dem))*ts);
title("demodulacion 1");
subplot(4,1,2);
plot(f,fftshift(fm*abs(fft(filtro))/n)*ts);
title("espectro del filtro H(f)");
subplot(4,1,3);
plot(f,fftshift(fm*abs(recfrec))*ts);
title("demodulacion 2(señal recuperada)");
subplot(4,1,4);
plot(t+0.05,recuperacion);
title("señal recuperada");



figure(5);
 subplot(2,1,1);
 plot(t,m);
 title('señal mensaje m(t)');
 subplot(2,1,2);
 plot(t,c);
 title('señal portadora c(t)');
%plot(filtro);

