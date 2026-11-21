class User:
    def __init__(self,name,email):
        #print("init class user \n",self)
        self.name=name
        self.email=email

    def Login(self):
        print(f"{self.name} is now logged in\n")
        print(f"{self.email} is now logged in\n")

user=User("alex","ali.ashraficortex@gmila.com")    

class Admin(User) :
    def manag_uer(self):
        print("manage admin user")
    def delet_account(self)    :
        print("delet accont")


user_obj=User("user","user.ashraficortex@gmila.com")   

admin=Admin("admin","admin@gmail.com")

user_obj.Login()    

admin.Login()    
