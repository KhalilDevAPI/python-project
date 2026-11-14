import math



intput_value1=int(input("enter number "))


    
outpu_value=0

input_operato=str(input(""))
if  input_operato=="/" or input_operato=='*' or input_operato=="-" or input_operato=="+":pass

input_value2=int(input(""))

if  input_operato=="/" or input_operato=='*' or input_operato=="-" or input_operato=="+":
    

    if input_operato =='+':
        outpu_value=intput_value1+input_value2
        print(outpu_value)
    elif input_operato=='-':
        outpu_value=intput_value1-input_value2
        print(outpu_value)
    elif input_operato=='*':
     if input_value2==0 or intput_value1==0:
        outpu_value=0
        outpu_value=intput_value1*input_value2
    elif input_operato=='/':
       if input_value2==0:
          print("error vivision by zero can not")
          outpu_value=0

       outpu_value=intput_value1/input_value2
else:pass




v=[7,2,1,3,4,5,6,8]
n=len(v)
print("lengh aray v is== ",n)
for i in range (n-1):
   ok=True
   for j in range(n- 1 - i):
      if v[j]>v[j+1]:
         v[j],v[j+1]=v[j+1],v[j]
         ok=False
  
print("v==    \n",v)


        
    


