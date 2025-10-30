num = [0 1]
den = [2 3 1 0]
G = tf(num,den);
[Gm,Pm,Wcg,Wcp] = margin(G)
disp(['Gain margin:',num2str(Gm)]);
Gm_db = 20*log10(Gm)
disp(['Gain margin in db:',num2str(Gm_db)]);
disp(['phase margin:',num2str(Pm)]);
W = [0.5 1 10];
[re,img] = nyquist(G,W)
re = squeeze(re);
img = squeeze(img);
r = sqrt(re.^2+img.^2);
tetha = angle(re + 1j*img)
figure;
polar(tetha,r,'o-')
title("ploar plot")
for K = 1:length(W)
    fprintf('w = %.2f ---> mag = %.4f ---> angle = %.4f\n',W(K),re(K),tetha(K)*180/pi);
end
