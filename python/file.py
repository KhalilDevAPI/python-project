
f=open(r"data.txt","a",encoding="utf-8")


for i in range(1, 100):
    f.write("\t"+str(i))
f.close

f=open(r"data.txt","r",encoding="utf-8")
print(f.read())

    
   
 