function[]=SignUp()
firstname=input('enter your first name: ','s');
lastname=input('enter your last name: ','s');
username=input('enter your user name: ','s');
pass=input('enter your password: ');
number=input('enter your namber: ');

[dataUser, dataAdmin]= GetData();
dataUser = [dataUser ; [{username},{pass}]];
xlswrite('Data.xlsx', dataUser,'login_user');

end