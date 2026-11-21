# Python program to
# demonstrate instantiating
# a class
from abc import ABC,abstractmethod


def  wellcom():
   print("wellcom to python")


class Dog:
    def __init__(self,name,age):
        self.name=str(name)
        self.age=int(age)
        #print("start the class object")
       
    def say_hi(self):
        print('Hello, my name is', self.name)

    # A simple class
    # attribute

    # A sample method
    attr1 = "mamal"
    def fun(self):
    
        print("I'm a", self.name,"\nage is==",self.age)

    # Driver code

# Object instantiation
Rodger = Dog('khalil ashrafi',12)

Rodger.fun()
Rodger.say_hi()
# Accessing class attributes
# and method through objects
#print(Rodger.attr1)
###########################################################################################
# Python program to show that the variables with a value
# assigned in the class declaration, are class variables and
# variables inside methods and constructors are instance
# variables.

# Class for Dog
class Dog:

    # Class Variable
    animal = 'dog'

    # The init method or constructor
    def __init__(self, breed, color):
        # Instance Variable
        self.breed = breed
        self.color = color

# Objects of Dog class
Rodger = Dog("Pug", "brown")
Buzo = Dog("Bulldog", "black")

print('Rodger details:')
print('Rodger is a', Rodger.animal)
print('Breed: ', Rodger.breed)
print('Color: ', Rodger.color)
print('\nBuzo details:')
print('Buzo is a', Buzo.animal)
print('Breed: ', Buzo.breed)
print('Color: ', Buzo.color)
# Class variables can be accessed using class
# name also
print("\nAccessing class variable using class name")
print(Dog.animal)

class Person:
    def __init__(self,age,name):
        self.name=name
        self.agr=age

p1=Person("emili**********************************",41)    
print(p1.name)
print(p1.agr)
#********************************************************************************************************
class Person:
  pass

p1 = Person()
p1.name = "Tobias"
p1.age = 25

print(p1.name)
print(p1.age)
#**********************************************************************************************

class Person:
  def __init__(self, name, age):
    self.name = name
    self.age = age
    print("start the class in connection dta  base")

p1 = Person("kahalil ashrafi", 28)
#************************************************************************************************
class Person:
  def __init__(self, name, age=18):
    self.name = name
    self.age = age

p1 = Person("higer ")
p2 = Person("yotang", 25)

print(p1.name, p1.age)
print(p2.name, p2.age)
print("*\n")


#**************************************************************************************************
class Person:
  def __init__(self, name, age, city, country):
    self.name = name
    self.age = age
    self.city = city
    self.country = country

p1 = Person("Linus", 30, "Oslo", "Norway")

print(p1.name)
print(p1.age)
print(p1.city)
print(p1.country)




    