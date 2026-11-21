import os
import string
from abc import ABC,abstractmethod


from pathlib import Path

#-----------------------------------------------------------------------

list_User=["ali","ashrafi","1364","ali.ashraficortex"]

file_name=input( str("enter your file name init format .txt\n"))

file_remove="30.txt"
#-------------------------------------------------------------------------


def Init_File(file_name):  

    return open(file_name,"a")


file_init=Init_File(file_name)


print("file_init\n",file_init.name)

print("file format is== ",file_init.__format__)

print("file remov==",file_remove)

file_remove=file_init.name

print("file as remove",file_remove)



#-----------------------------------------------------------------------

def Write_To_file_Txt(file_name):
    
    file = open(file_name,"a")
    for i in range(1 ,4):
      file.write(list_User[i])
      file.close

 #-----------------------------------------------------------------------   
def Read_File(file_name): 
  with open(file_name) as file:
    print(file.read())
  
    file.close
    #with open("File2.txt") as f:pass
 # for x in f:
   # print(x)
#-------------------------------------------------------------------------


file_init=Init_File(file_name)

print("Active File init\n",file_init)


Write_To_file_Txt(file_name)


Read_File(file_name)



file = Path() / 'ashora.mp3'  # or Path('./doc.txt')
print(" address path is ==",Path)

print("size==",zip,"byte")




def convert_bytes(num):
    """
    this function will convert bytes to MB.... GB... etc
    """
    for x in ['bytes', 'KB', 'MB', 'GB', 'TB']:
        if num < 1024.0:
            return "%3.1f %s" % (num, x)
        num /= 1024.0


def file_size(file_path):
    """
    this function will return the file size
    """
    if os.path.isfile(file_path):
        file_info = os.stat(file_path)
        
        return convert_bytes(file_info.st_size)


    

file_path =Path() / 'ashora.mp3' 

print("fil path==\n\r",file_path)

print (file_size(file_path))

#print("size file is== ",size)

inp=input("enter yes or no delet==")

file= open(file_name,"r")

if inp=='yes':

    print("file name for remove",file.name)
    if os.path.exists(file.name):
        print("yes file is active remove::\n")
        #Init_File(file_name)
     #   os.remove("master.txt")
    else :print("No File")
   
else:print("The file does not exist")


  
  # Source - https://stackoverflow.com/q/53607295
# Posted by Andy
# Retrieved 2026-11-15, License - CC BY-SA 4.0

# Source - https://stackoverflow.com/a/53607616
# Posted by Incognos, modified by community. See post 'Timeline' for change history
# Retrieved 2026-11-15, License - CC BY-SA 4.0

try:
        masterpath = os.path.join(path, "master.txt") 
        print("master---------------------")
        with open(masterpath, 'r') as f:
            s = f.read()
        f.close()
        exec(s)
        g.truncate()
        g.close()
        os.remove(masterpath)
except WindowsError:
            time.sleep(sleep) 


#with open("demofile.txt", "r") as f:
  #print(f.read())