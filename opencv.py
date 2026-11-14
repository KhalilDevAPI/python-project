import os

if os.path.exists("demofile.txt"):
  os.remove("demofile.txt")
else:
  print("The file does not exist")

file = open("File2.txt","a")


for i in range(30000):
    file.write(str(i)+"\n")
  
with open("File2.txt") as file:
  print(file.read())


with open("File2.txt") as f:
  for x in f:
    print(x)






#with open("demofile.txt", "r") as f:
  #print(f.read())