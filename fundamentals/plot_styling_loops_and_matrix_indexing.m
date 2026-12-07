%% Exercise 1
close all   
clearvars     
clc       

q = input('Give the ratio q of the geometric sum: ');
n = input('Give the number n (the largest exponent): ');

geom_sum = 0;

for k = 0:n
    term = q^k;
    geom_sum = geom_sum + term;
end

%% Exercise 2
close all
clearvars
clc

%% (a)
for x = 3:3:27      
    disp(x)        
    pause(0.5)    
end

%% (b)
for i = 1:5
    disp(i)
    pause   
end

%% (c)
for k = 1:9         
    value = 3 * k; 
    disp(value)  
    pause(0.5)     
end

%% Exercise 3
close all      
clearvars       
clc             

for i = 5:9     
    a = ['m', 'b', 'g', 'y', 'r']
    hold on       
    axis equal     
    axis([-10, 10, 0, 10])    
    x = -i:0.1:i          
    y = sqrt(i^2 - x.^2)      
    plot(x, y, a(i - 4))        
    xlabel('x')            
    ylabel('y')          
    title('Rainbow')             
    legend({'$y = \sqrt{i^2 - x^2}$'}, 'interpreter', 'latex')
end

%% 3(b)
close all
clearvars
clc

tic                 

for i = 5:9
    a = ['m', 'b', 'g', 'y', 'r']
    hold on
    axis equal
    axis([-10, 10, 0, 10])
    x = -i:0.1:i
    y = sqrt(i^2 - x.^2)
    plot(x, y, a(i - 4))
    xlabel('x')
    ylabel('y')
    title('Rainbow')
    legend({'$y = \sqrt{i^2 - x^2}$'}, 'interpreter', 'latex')
end

toc                

%% 3(c)
close all
clearvars
clc

tic

for i = 5:9
    a = ['m', 'b', 'g', 'y', 'r']; 
    hold on
    axis equal
    axis([-10, 10, 0, 10]);
    x = -i:0.1:i;
    y = sqrt(i^2 - x.^2);
    plot(x, y, a(i - 4));
    xlabel('x');
    ylabel('y');
    title('Rainbow');
    legend({'$y = \sqrt{i^2 - x^2}$'}, 'interpreter', 'latex');
end

toc

%% 3(d)
close all
clearvars
clc

tic

a = ['m', 'b', 'g', 'y', 'r'];  
figure
hold on                        
axis equal
axis([-10, 10, 0, 10]);
xlabel('x');
ylabel('y');
title('Rainbow');

for i = 5:9
    x = -i:0.1:i;           
    y = sqrt(i^2 - x.^2);     
    plot(x, y, a(i - 4));   
end

legend({'$y = \sqrt{i^2 - x^2}$'}, 'interpreter', 'latex');

toc

%% 4(a)
clearvars;
close all;
clc
x = -pi:0.1:pi;        
y = sin(2*x);       
plot(x, y, 'k');      
title('Sine Curve')
hold on             
% green star
for i = 1:length(x)   
    plot(x(i), y(i), 'g*') 
    pause(0.02);       
end

%% 4(b)
clearvars;
close all;
clc
x = -pi:0.1:2*pi;    
y = sin(2*x);
plot(x, y, 'k');
title('Sine Curve')
hold on

for i = 1:length(x)    
    plot(x(i), y(i), 'g*')
    pause(0.02);     
end

%% 4(c)
clearvars;
close all;
clc
x = -pi:0.1:2*pi;
y = sin(2*x);
plot(x, y, 'k');
title('Sine Curve')
hold on

for i = 1:length(x)
    if y(i) > 0.6        
        plot(x(i), y(i), 'r*')  
    else
        plot(x(i), y(i), 'g*')  
    end
    pause(0.02);        
end

%% 4(d)
clearvars;
close all;
clc
x = -pi:0.1:2*pi;
y = sin(2*x);
plot(x, y, 'k');
title('Sine Curve')
hold on

for i = 1:length(x)
    if y(i) > 0.6            
        plot(x(i), y(i), 'r*')  
    elseif y(i) < -0.6         
        plot(x(i), y(i), 'b*')  
    else                      
        plot(x(i), y(i), 'g*')  
    end

    pause(0.02);           
end

%% Exercise 5(a)
clearvars
close all
clc

v = [1, 2, 1, -1, 0, 5, -2, 3];  

minimum = inf;   

for element = v 
    if element < minimum
        minimum = element;  
    end
end

disp(['The smallest element in the vector is ', num2str(minimum)])

%% Exercise 5(b) 
clearvars
close all
clc

v = [1, 2, 1, -1, 0, 5, -2, 3];

maximum = -inf;    

for element = v
    if element > maximum
        maximum = element; 
    end
end

disp(['The largest element in the vector is ', num2str(maximum)])

%% Exercise 6
clearvars
close all
clc

A = input('Give a matrix A (for example: [1 4; 5 2]): ');

count_greater_than_3 = 0;

for row = 1:size(A, 1)    
    for col = 1:size(A, 2)  

        element = A(row, col);  

        if element > 3
            count_greater_than_3 = count_greater_than_3 + 1; 
        end

    end
end

disp(['The number of elements greater than 3 is ', num2str(count_greater_than_3)])