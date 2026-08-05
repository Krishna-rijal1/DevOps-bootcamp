#! /bin/bash
apt update
 sudo apt install default-jdk -y

 java_version=$(java -version 2>&1 | grep "java version\|openjdk version" | awk '{pront substr($3,2,1)})
 if["java_version"== "" ]
 then 
   echo installing java failed.no java version found

   elif["java_version"== "1." ]
   then
   echo an old version of java installation found
   elif["java_version" -ge 11 "]
   then
   echo java version 11 or greater installed successfully
   fi



