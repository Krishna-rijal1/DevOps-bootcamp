

##  Script starts
#!/bin/bash
 “Run this file using bash shell.”
## update system packages

apt update
 ## Refreshes package list so system knows latest software.

## Create variable for new user
NEW_USER=myapp
 Stores username `myapp` in a variable.

##  Install required tools
apt install -y nodejs npm curl wget net-tools

Installs:
Node.js → runs app
npm → installs dependencies
curl/wget → downloads files
net-tools → checks network/ports

##  Ask for log directory(-n stay on same line)

echo -n "Set log directory location for the application (absolute path): "
read LOG_DIRECTORY

 Asks user where logs should be stored.

##  Check or create log folder

if [ -d $LOG_DIRECTORY ]
then
  echo "$LOG_DIRECTORY already exists"
else
  mkdir -p $LOG_DIRECTORY
  echo "A new directory $LOG_DIRECTORY has been created"
fi

 If folder exists → use it
 If not → create it


##  Show Node.js version

node_version=$(node --version)
echo "NodeJS version $node_version installed"

 Displays installed Node.js version

##  Show npm version

npm_version=$(npm --version)
echo "NPM version $npm_version installed"
Displays npm version



##  Create service user


useradd $NEW_USER -m

 Creates a new user called `myapp`

##  Give folder permission(-R =Give ownership of the log folder to the myapp user, including all files inside it.”)

chown $NEW_USER -R $LOG_DIRECTORY

 Gives `myapp` ownership of log folder
 So it can write logs there

##  Download app as myapp user

runuser -l $NEW_USER -c "wget https://node-envvars-artifact.s3.eu-west-2.amazonaws.com/bootcamp-node-envvars-project-1.0.0.tgz"


 Downloads application using `myapp`


##  Extract app(l=login as user c=command)

runuser -l $NEW_USER -c "tar zxvf ./bootcamp-node-envvars-project-1.0.0.tgz"

 Unzips downloaded file

##  Run Node.js app

runuser -l $NEW_USER -c "
    export APP_ENV=dev && 
    export DB_PWD=mysecret && 
    export DB_USER=myuser && 
    export LOG_DIR=$LOG_DIRECTORY && 
    cd package && 
    npm install && 
    node server.js &"

 As `myapp` user:

 sets environment variables (app settings)
 goes into app folder
 installs dependencies
 starts app in background

##  Check running process(-V EXCLUDE COMMAND MEANING GIVE OUTPUT WITHOUT PRINTING THE INPUT)

ps aux | grep node | grep -v grep

 Shows if Node.js app is running


##  Check port 3000(-LNTP=LISTENING PORTS,TCP CONN, SHOWS NUMBER,SHOWS)
netstat -ltnp | grep :3000
 
Confirms app is listening on port 3000



