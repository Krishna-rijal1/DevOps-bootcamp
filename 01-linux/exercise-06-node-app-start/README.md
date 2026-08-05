Write a bash script with following logic: 

Install NodeJS and NPM and print out which versions were installed
Download an artifact file from the URL: https://node-envvars-artifact.s3.eu-west-2.amazonaws.com/bootcamp-node-envvars-project-1.0.0.tgz. Hint: use curl or wget
Unzip the downloaded file
Set the following needed environment variables: APP_ENV=dev, DB_USER=myuser, DB_PWD=mysecret
Change into the unzipped package directory
Run the NodeJS application by executing the following commands:  npm install and node server.js
Notes:

Make sure to run the application in background so that it doesn't block the terminal session where you execute the shell script
If any of the variables is not set, the node app will print error message that env vars is not set and exit
It will give you a warning about LOG_DIR variable not set. You can ignore it for now.
and the solution:

This bash script automates the full setup and deployment of a Node.js application. It starts by updating the system and installing required tools such as Node.js, npm, curl, wget, and net-tools, which are necessary for running and managing the application.

apt update
apt install -y nodejs npm curl net-tools

Next, it asks the user to provide a log directory path and checks whether the directory already exists. If it does not exist, the script creates it so the application has a proper place to store logs.

echo -n "Set log directory location for the application (absolute path): "
read LOG_DIRECTORY

if [ -d $LOG_DIRECTORY ]
then
  echo "$LOG_DIRECTORY already exists"
else
  mkdir -p $LOG_DIRECTORY
  echo "A new directory $LOG_DIRECTORY has been created"
fi

Then the script verifies the installed versions of Node.js and npm to confirm the environment is properly set up.
\
node --version
npm --version

After that, it downloads the Node.js application from a remote source, extracts it, and sets the required environment variables needed for the application to run correctly.

wget https://node-envvars-artifact.s3.eu-west-2.amazonaws.com/bootcamp-node-envvars-project-1.0.0.tgz
tar zxvf ./bootcamp-node-envvars-project-1.0.0.tgz

export APP_ENV=dev
export DB_PWD=mysecret
export DB_USER=myuser

Next, it navigates into the application folder, installs dependencies, and starts the application in the background so it continues running without blocking the terminal.

cd package
npm install
node server.js &
Finally, it verifies that the application is running and checks that it is listening on port 3000.
ps aux | grep node | grep -v grep
netstat -ltnp | grep :3000