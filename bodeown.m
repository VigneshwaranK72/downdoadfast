num = [0 100];
den1 = conv([1 0],[0.1 1]);
den = conv([den1],[0.001 1]);
G = tf(num,den);
a = -3;
b = 3;
w =logspace(a,b);
bode(G,w);
grid on;
[GM,PM,PCF,GCF] = margin(G)