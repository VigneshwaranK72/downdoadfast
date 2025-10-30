%nyqusit 
num = [1 2]
den = [1 0 -1]
A = tf(num,den);
nyquist(A)
grid on;
axis equal;

w= [0 0.5 1 10]

for i = 1:length(w)
    var = evalfr(A,1j*w(i));
    fprintf('At W = %.2f rad/sec: Real = %.4f, imag = %.4f\n',w(i),real(var),imag(var));
end