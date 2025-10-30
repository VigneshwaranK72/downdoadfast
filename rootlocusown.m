num = [0 1];
den = [1 6 8 0];
sys = tf(num,den);x

rlocus(sys);
grid on;
title('root locus');

%centroid 
p = pole(sys)
z = zero(sys)
n = length(p)
m = length(z)
centroid = (sum(p) - sum(z))/(n-m);
asym_angle = ((2*(0:(n-m-1))+1)*180)/n-m

disp(["centroid:"]);
disp(centroid);

disp(["asym_angle:"]);
disp(asym_angle);

%breakout 
syms s;
K = poly2sym(den,s)/poly2sym(num,s)
K_der = diff(K,s)
break_point = double(solve(K_der==0))

