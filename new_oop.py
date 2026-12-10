
class Student:

   def __init__(self,name,family,code,password):
    
      self.name=name
      self.family=family
      self.password=password
      self.code=code

   def register(self,code_register):
      self.code=code_register
   def insert_codemelli(code,self):
      self.code=code
   
   def print_info(self): 
    return self.name,self.code
   

s1=Student('ali','ashrafi','0603142','123456')

s1.register(6303232)

#print("object s1 is==\n",s1)

str_name=s1.print_info()

print("name is \n",str_name)

s1=Student('reza','zazmani','986532','987654')
#print("object s1 ==\n",s1)
str_name=s1.print_info()

print("name is \n",str_name)



#print("class s2==\n",s2)
def value_check(valu):
   if valu is None:
      print("value is None")
   else:print("value is ",valu)

value_check(None)

 