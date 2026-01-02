clc;close all;clear all;
s = tf('s');
G = (s*s-4*s+13)/(s*((s+2)*(s+4)));
figure;
nyquist(G);