
num = [25];
den = [1 6 25];
sys = tf( num , den );
step(sys);

%calculation:
Wn = sqrt(num);
ep = den(2)/(2*Wn);
Wd = Wn*sqrt(1-ep^2);
%1. find the tetha value
tetha = atan(sqrt(1-ep^2)/ep);
disp(['tetha: ', num2str(tetha)]);
%2.find the rise time
R_time = (pi - tetha)/Wd;
disp(['Rise time: ', num2str(R_time)]);
%3.peaktime
P_time = pi/Wd;
disp(['Peak time: ', num2str(P_time)]);
%3.maximum peak overshooty
Mp = exp((-ep*pi)/sqrt(1-ep^2))*100;
disp(['Maximum peak overshoot: ', num2str(Mp),'%']);
%4.setting time
tc = 1/(ep*Wn);
disp(['time_constant: ', num2str(tc)]);
disp(['settling time for 2% error: ', num2str(4*tc)]);
disp(['settling time for 5% error: ', num2str(3*tc)]);


% Compute Steady-State Error (for unit step input)
  % simulate response
%rise time 
