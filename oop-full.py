from abc import ABC, abstractmethod
class Car :
   def __init__(self,brand):
      
      self.brand=brand
      print("self== ",self)

   def Show(x):
    print(f"brand:{x.brand}")   


car_object=Car("toyita")
car_object.Show()

   

#-----------------------------------Inheritance--------------------------------------
class  Car:
    def __init__(self,brand):
        self.brand=brand
        print("self init")
     
    def show_model(self):
       
        print("selfbrand",self.brand)
       
 
car=Car('volvo313')
car.show_model()


class Person:
  def __init__(self, name, age):
    self.name = name
    self.age = age

  def greet(self):
    print("Hello, my name is " + self.name)

p1 = Person("Emil", 25)
p1.greet()

#----------Encpsulaeion---------------------------------------------------------------

class Bankaccount:
   def __init__(self,balanc):
        self._balanc=balanc

   def get_account(self):
      return self._balanc
      
acc=Bankaccount(20.300)   
print("acc._balanc\n\r",type(acc._balanc))

print( acc.get_account())

#-------------polymorphism------------------------------------------   
class Cat:
   def speak(self):
      # print("self==",self)
       print("meo")

class Dog:   
   def speak(self):
       #print("self==",self)
       print("bark")  
       
class Cow:   
   def speak(self):
       #print("self==",self)
       print("cow mamamamm")     

def animal_soud(animal):
    # print("animal==",animal)
     animal.speak()
 
animal_soud(Cat())
animal_soud(Dog())
animal_soud(Cow())

#-------------------------------------------------------------

#x = MySubclass()
#x.some_action()
#-1----------------------------------------------------------
a=12
b=5
print(a/b)
print("\n")
print(a*b)
print("\n")
print(a**b)
print("\n")
print(a%b)
if a==12:
   print("ok")

if 12==a:
   print("yes")
else :print("no")
st=['ali',1.2,True,"reza"]
print(80*'*')
for i in st:
   print("i==",i,"type==",type(i))

print(80*'*')
x=55
z=45
print(f"x== is: {x*2}")

for i in range(1,11):
    for j in range(1,11):
       print(i*j,end="\t")

#----------------------------------------------------------
class Student:
   def __init__(self,name,family,code,password):
      self.name=name
      self.family=family
      self.password=password
      self.code=code
   def register(self)      :
      pass
   def print_info(self):
      pass


s1=Student('ali','ashrafi','0603142','123456')
print(s1)
  