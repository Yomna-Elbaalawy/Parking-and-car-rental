function [] = UserOptions()
fprintf('CAR RENTAL SYSTEM \n WECLOME \n')
 fprintf('CAR MODEL \n')   
 [text,data]=xlsread('information.xlsx','carmodel','A1:B7');
 disp(data)
 
     fprintf(' The prices for all cars  \n') 
     
            price=xlsread('information.xlsx','carmodel');
            bar(price)
            [a,names] = xlsread('information.xlsx','carmodel');
            set(gca,'XTICKLabel',names(:,2)');
             ylabel('The price per hour')
             xlabel('The Car ]Model')
             axis tight
            cachoice=input('choose the car you went : ');
            clc
            hour=input('Enter how many Hours did you need : ');
            fprintf('Did you want a car with a driver or without a driver ')
            fprintf('\n 1-car with a driver \n 2-without a driver\n ')
            achoice=input('Enter your choice regarding the driver : ');
            if(achoice==1)
            fprintf('Did you want The Driver be \n 1-Man \n OR \n 2-Woman \n') 
                   mw=input(' : ');
                   carprize=a(cachoice,:)*hour;
                   
                   if (mw==1)
                       rate=xlsread('information.xlsx','sheet3');
                        bar(rate)
                       [a,names] = xlsread('information.xlsx','sheet3');
                        set(gca,'XTICKLabel',names');
                        legend('THE PRICE','THE RATE')
                         ylabel('The price per hours')
                        title('DIVER EVALUATION');
                       dchoice=input('choose the Driver number you went : ');
                       [d]= xlsread('information.xlsx','sheet3');
                        w=d(:,1);
                        [a,x] = xlsread('information.xlsx','carmodel');
                        n=x(:,2);
                        n1=n(cachoice,:);
                        fprintf('car model :')
                        disp(n1)
                        s=names(dchoice,:);
                        fprintf('Driver name :')
                        disp(s)
                        fcost=carprize+(w(dchoice)*hour);
                        fprintf('the final cost %d E \n ',fcost)
                        fprintf('\n If you take more hours than the specified hours the cost will increase by 60E per hour ' )
          
                   else
                        rate=xlsread('information.xlsx','sheet2');
                        bar(rate)
                       [a,names] = xlsread('information.xlsx','sheet2');
                        set(gca,'XTICKLabel',names');
                        legend('THE PRICE','THE RATE')
                         ylabel('The price per hours')
                        title('DIVER EVALUATION');
                       dchoice=input('choose the Driver number you went : ');
                       [d]= xlsread('information.xlsx','sheet3');
                        w=d(:,1);
                        [a,x] = xlsread('information.xlsx','carmodel');
                        n=x(:,2);
                        n1=n(cachoice,:);
                        fprintf('car model:')
                        disp(n1)
                        s=names(dchoice,:);
                        fprintf('Driver name :')
                        disp(s)
                        fcost=carprize+(w(dchoice)*hour);
                        fprintf('the final cost %d E \n ',fcost)
                        fprintf('\n If you take more hours than the specified hours the cost will increase by 60E per hour ' )
                   end
            else
                carprize=a(cachoice,:)*hour;
                fprintf('the final cost %d E  \n',carprize)
                fprintf('\n If you take more hours than the specified hours the cost will increase by 60E per hour ' )
            end
                   
end
           