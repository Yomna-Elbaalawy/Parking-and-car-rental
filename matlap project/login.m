function [done] = login (admin,data)
clc
disp('please log in : ')
pause(2);
    done = 0;
    user = input('enter UserName : ','s');
    pass = input('enter Password : ');
    
    
    
    if admin == 0                   % login as user
       for i = 1: length(data)
           if size(data{i,1})== size(user)
              if user== data{i,1}
                  if size(pass)== size(data{i,2})
                      if pass== data{i,2}
                            done = 1;
                      end
                  end
              end
           end
       end
       if done == 1
          disp('Hello :)')
              UserOptions() 
       else 
           disp('Wrong username or password :(')
           Main();
       end  
    end
    if admin == 1               % login as admin
        for i = 1: length(data)
           if size(data{i,1})== size(user)
              if user== data{i,1}
                  if size(pass)== size(data{i,2})
                      if pass== data{i,2}
                            done = 1;
                      end
                  end
              end
           end
       end
       if done == 1
          disp('Hello :)')
             AdminOptions();
       else 
           disp('Wrong username or password :(')
           Main();
       end
    end
end