function [] = Parking ()
S = ['A':'Z'];
clc
disp('welcome to our Parking Service :)')
pause(2);
name = input('Please enter your name: ','s');
[a,parkingData] = xlsread('Data.xlsx','parking');
done = 0;
empty=0;
for i = 1:3
    for j = 1:3
        if size(name) == size(parkingData{i,j})
           if  name == parkingData{i,j}
              done = 1;
              urow = i;
              ucolumn = j;
           end
        elseif size(parkingData{i,j}) == size('empty')
            if parkingData{i,j} == 'empty'
           empty = 1;
           row = i;
           column = j;
            end
    end
    end
end
if done == 1
   fprintf("Hello %s \n Your car in place number (%1.0f - %s)\n",name,urow,S(ucolumn));
elseif empty == 1
    fprintf("Hello %s \n There is an empty place in (%1.0f - %s)\n",name,row,S(column));
    pause(1);
    disp('it will cost you 10 EGP/hour');
    pause(1);
    hours = input('How many hours do you want\n 0 => Exit \n hours : ');
    if hours > 0
       fprintf('please pay %4.1f \n Thank you\n',hours * 10);
       parkingData{row,column} = name;
       xlswrite('Data.xlsx',parkingData,'parking');
    end    
end
    
end