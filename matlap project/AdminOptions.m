function []=AdminOptions()
disp('HellOooooo');
option=input('what do you want to control today? \n  1)users \n 2)exit \n');
if  option==1
      [dataUser,a] = GetData();
    clc
    usersOption = input('1) Show users \n 2) delete user\n');
    clc
    if usersOption == 1
        disp('current users are:');
        disp(dataUser(:,1));
        op = input('1) Exit \n2) Back to admin screen \n');
        if op == 1    
        elseif op == 2
            AdminOptions();
        end
    elseif usersOption == 2
        user = input('enter user name number to delete : ');
        writematrix(nan(size(dataUser)),'Data.xlsx',"WriteMode",'inplace','UseExcel',1,"PreserveFormat",1);
        dataUser(user,:)=[];
        
        
    xlswrite('Data.xlsx',dataUser,'login_user');
        op = input('1) Exit \n2) Back to admin screen \n');
        if op == 1    
        elseif op == 2
            AdminOptions();
        end
    end
end
end