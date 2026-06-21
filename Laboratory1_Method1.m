clear all;
close all;
clc;
warning('off');

textsize=16;
load Laboratory1DataSet2.mat;

deltaT=Ts;
L1=length(time);
omega0=2*pi*50;

VDerivative_1st=zeros(L1,1);
IDerivative_1st=zeros(L1,1);
VMag=zeros(L1,1);
IMag=zeros(L1,1);
ZMag=zeros(L1,1);
ZAng=zeros(L1,1);
for j1=3:L1
    VDerivative_1st(j1)=(3*VoltageA(j1)-4*VoltageA(j1-1)+VoltageA(j1-2))/(2*deltaT);
    IDerivative_1st(j1)=(3*IA(j1)-4*IA(j1-1)+IA(j1-2))/(2*deltaT);
    VMag(j1)=sqrt(VoltageA(j1)^2+(VDerivative_1st(j1)/omega0)^2);
    IMag(j1)=sqrt(IA(j1)^2+(IDerivative_1st(j1)/omega0)^2);
    ZMag(j1)=VMag(j1)/IMag(j1);
    ZAng(j1)=atan(VoltageA(j1)*omega0/VDerivative_1st(j1))-atan(IA(j1)*omega0/IDerivative_1st(j1));
    if ZAng(j1)<-1
        ZAng(j1)=ZAng(j1)+pi;
    end
end

L2=L1;
figure
subplot(211)
plot(time(1:L2),VoltageA(1:L2)); grid minor;
%xlabel('Time in seconds','fontsize',textsize,'fontweight','normal');
ylabel('Voltage (V)','fontsize',textsize,'fontweight','normal');
h=gca;
set(h,'FontSize',textsize,'fontweight','normal');
subplot(212);
plot(time(1:L2),IA(1:L2)); grid minor;
xlabel('Time in seconds','fontsize',textsize,'fontweight','normal');
ylabel('Current (A)','fontsize',textsize,'fontweight','normal');
h=gca;
set(h,'FontSize',textsize,'fontweight','normal');

figure
subplot(211)
plot(time(1:L2),VMag(1:L2)); grid minor;
%xlabel('Time in seconds','fontsize',textsize,'fontweight','normal');
ylabel('Voltage magnitude (V)','fontsize',textsize,'fontweight','normal');
h=gca;
set(h,'FontSize',textsize,'fontweight','normal');
title('Voltage magnitude');
subplot(212);
plot(time(1:L2),IMag(1:L2)); grid minor;
xlabel('Time in seconds','fontsize',textsize,'fontweight','normal');
ylabel('Current magnitude (A)','fontsize',textsize,'fontweight','normal');
h=gca;
set(h,'FontSize',textsize,'fontweight','normal');
title('Current magnitude');

figure
subplot(211)
plot(time(1:L2),ZMag(1:L2)); grid minor;
%xlabel('Time in seconds','fontsize',textsize,'fontweight','normal');
ylabel('Impedance magnitude (ohm)','fontsize',textsize,'fontweight','normal');
h=gca;
set(h,'FontSize',textsize,'fontweight','normal');
title('Impedance magnitude');
subplot(212)
plot(time(1:L2),ZAng(1:L2)); grid minor;
xlabel('Time in seconds','fontsize',textsize,'fontweight','normal');
ylabel('Impedance angle (Radian)','fontsize',textsize,'fontweight','normal');
h=gca;
set(h,'FontSize',textsize,'fontweight','normal');
title('Impedance angle');
disp("MATLAB script finished successfully.");
