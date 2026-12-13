function [done] = Main ()
[dataUser,dataAdmin]= GetData();            % get data from excel
disp('Hello To our Application :)')
pause(3);
clc
adminUserOption = input('Are You Admin or User ? \n 1) Admin \n 2) User \n 3)exit \n');
if adminUserOption == 1
   login(1,dataAdmin);
elseif adminUserOption == 2
    clc
    disp('How Can I Help You ?');
    parkingRentOption = input(' 1)Parking \n 2)Rent \n');
    if parkingRentOption == 1
       Parking();
    elseif parkingRentOption == 2
        clc
        disp('do you have account?');
        signLogOp=input('1)I have account \n 2)it is my first time \n' ); 
        if signLogOp==1
        login(0,dataUser);
        elseif signLogOp==2
            SignUp();
            % user option
            
        end
    end
else
end


end