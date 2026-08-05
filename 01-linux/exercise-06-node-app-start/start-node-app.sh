##Extend the script to accept a parameter input log_directory: a directory where application will write logs.

The script will check whether the parameter value is a directory name that doesn't exist and will create the directory, if it does exist, it sets the env var LOG_DIR to the directory's absolute path before running the application, so the application can read the LOG_DIR environment variable and write its logs there.

Note:

Check the app.log file in the provided LOG_DIR directory.
This is what the output of running the application must look like: node-app-output.png


#!/bin/bash

#praparing env
apt update

echo "install node, npm ,curl ,wget, net-tools"
apt install -y nodejs npm curl net-tools    #install pacjages


# read user input for log directory
echo -n "set  log directory location for the application (absolute path)" #i.e/home/users/logs
read LOG_DIRECTORY
if [ -d $LOG_DIRECTORY ]
then
echo "$LOG_DIRECTORY already exists"
else
  mkdir -p $LOG_DIRECTORY
  echo "A new directory $LOG_DIRECTORY has been created"
fi

#displays nodejs version
node_version=$(node --version)
echo "NodeJS version $node_version installed"

#displays nnpm version
npm_version=$(npm --version)
npm_version=$(npm --version)
echo "NPM version $npm_version installed"

## fetch NodeJS project archive from s3 bucket

wget https://node-envvars-artifact.s3.eu-west-2.amazonaws.com/bootcamp-node-envvars-project-1.0.0.tgz. 

# extract the project archive to ./package folder
tar zxvf ./bootcamp-node-envvars-project-1.0.0.tgz

# set all needed environment variables
export APP_ENV=dev
export DB_PWD=mysecret
export DB_USER=myuser 


# change to package directory
cd package

# install application dependencies
npm install

#start the nodejs application in the background
node server.js &

# display that nodejs process is running
ps aux |grep node| grep -v grep

# display that nodejs is running on port 3000
netstat -ltnp | grep :3000
