function [dataUser , dataAdmin] = GetData()
[a,b, dataUser] = xlsread('Data.xlsx','login_user') ;       %users Data
[a,b,dataAdmin] = xlsread('Data.xlsx','login_admin') ;       %admins Data

end
