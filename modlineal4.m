
close all;
% Practica 1 ejercicio 1
t0=0.15;
dt=0.0001;
t=-t0:dt:t0;
Fs=75000;
ts=1/Fs;
u=0.85;
A=2/u;
%señal mensaje
m=(t<=(t0/3) & t>=0).*1 - ((t0/3)<t & t<=2*t0/3 ).*2 ;
fm=250;
%señal portadora
c=cos(500*pi*t);
%señal modulada

hilbert1=hilbert(m);
s=m.*c + hilbert1.*sin(500*pi*t);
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

filtro=sinc(100*t)*100;
n=length(mw)-1;
recuperacion=conv(r,filtro,'same')*dt;

%graficas
figure(1);
plot(t,s);
title("señal modulada");


figure(2);
subplot(2,1,1);
plot(f,fftshift(fm*abs(mw)/n));
title("espectro de m(t)");
subplot(2,1,2);
plot(f,fftshift(fm*abs(sw)/n));
title("espectro de s(t)");


figure(3);
plot(t,p);
title("potencia de s(t)");


figure(4);
subplot(4,1,1);
plot(f,fftshift(abs(dem)));
title("demodulacion 1");
subplot(4,1,2);
plot(f,fftshift(fm*abs(fft(filtro))/n));
title("espectro del filtro H(f)");
subplot(4,1,3);
plot(f,fftshift(fm*abs(fft(recuperacion))));
title("demodulacion 2(señal recuperada)");
subplot(4,1,4);
plot(t,recuperacion);
title("señal recuperada");

figure(5);
 subplot(2,1,1);
 plot(t,m);
 title('señal mensaje m(t)');
 subplot(2,1,2);
 plot(t,c);
 title('señal portadora c(t)');
%plot(filtro);
figure(6)
plot(f,fftshift(fm*fft(hilbert1)));
title("tranformada de hilbert de m(t) en frecuencia");

