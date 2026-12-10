from random import random
from random import seed
from random import choice
from random import randint
# seed random number generator
seed(1)
print(f"end speed is speed(1)")

# generate some random numbers
print(random(), random(), random())
# reset the seed
# generate some random numbers
value = randint(990,1000)
print("value",value)


# generate some integers
for _ in range(10):
	value = randint(990,1000)
	print(value)

arr=[2,4,5,6,7,8,91,0,21,33,45,67,59]


x=int(input("enter number sort"))
res=-1

for i in range(len(arr)):

    if arr[i]==x:
        res=i
        break

if res!=-1:
    print(f"fo=={res}")
else :
    print("NO search")        

sequence = ["a","b","c","d"]
print(sequence)
# make choices from the sequence
for _ in range(5):
	selection = choice(sequence)
	print(selection)    