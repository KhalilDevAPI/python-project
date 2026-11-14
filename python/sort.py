
v=[0,45,21,5,3,6,-1,80]
n=len(v)
print("lengh aray v is== ",n)
for i in range (n):
   ok=True
   for j in range(n- 1 - i):
      
      if v[j]>v[j+1]:
         v[j],v[j+1]=v[j+1],v[j]
         #print("v[j]==",v[j])
       
         #print("v[j+1]==",v[j+1])
         #print("\n")
         ok=False
#print("j== ",j)
   

  
print("v==    \n",v)
odd=[20]
even=[]
for i in range(1 , 30 , 1):
        
         if i%2==0:
             odd[j+1]=i
           
           
        
         
print("odd\n",odd)
print("even",even)



              


        