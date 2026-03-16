clear all; close; clc;
x=[0 2 4 6 9 11 12 15 17 19];
y=[5 6 7 6 9 8 8 10 12 12];
% Fit a polynomial to the data
p = polyfit(x, y, 2);
p_o=polyfit(x,y,1);

y1=p(1)*x.^2+p(2)*x+p(3);
yo=p_o(1)*x+p_o(2);

scatter(x,y,'r*');
hold on;

plot(x, y1, '-b')
plot(x,yo,'-r')
legend("Data Set","2nd Deg", "Linear")
xlabel('X'); ylabel("y");grid on;
title("2nd Degree Polynomial Fit")