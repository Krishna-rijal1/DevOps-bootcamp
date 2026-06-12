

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

##  Ask for log directory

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

##  Give folder permission

chown $NEW_USER -R $LOG_DIRECTORY

 Gives `myapp` ownership of log folder
 So it can write logs there

##  Download app as myapp user

runuser -l $NEW_USER -c "wget https://node-envvars-artifact.s3.eu-west-2.amazonaws.com/bootcamp-node-envvars-project-1.0.0.tgz"


👉 Downloads application using `myapp`

  .

## 🔹 12. Extract app

```bash id="s12"
runuser -l $NEW_USER -c "tar zxvf ./bootcamp-node-envvars-project-1.0.0.tgz"
```

👉 Unzips downloaded file

  .

## 🔹 13. Run Node.js app

```bash id="s13"
runuser -l $NEW_USER -c "
    export APP_ENV=dev && 
    export DB_PWD=mysecret && 
    export DB_USER=myuser && 
    export LOG_DIR=$LOG_DIRECTORY && 
    cd package && 
    npm install && 
    node server.js &"
```

👉 As `myapp` user:

* sets environment variables (app settings)
* goes into app folder
* installs dependencies
* starts app in background

  .

## 🔹 14. Check running process

```bash id="s14"
ps aux | grep node | grep -v grep
```

👉 Shows if Node.js app is running

  .

## 🔹 15. Check port 3000

```bash id="s15"
netstat -ltnp | grep :3000
```

👉 Confirms app is listening on port 3000

  .

# 🚀 Final Summary

This script:

* Installs required tools
* Creates log folder
* Creates secure user (`myapp`)
* Assigns permissions
* Downloads and runs Node.js app
* Sets environment variables
* Runs app in background
* Checks if app is running correctly

  .

# 🧠 One-line meaning

👉 “This script automatically sets up and runs a Node.js application safely using a dedicated user and stores logs in a chosen directory.”

  .

If you want next, I can:
✔ fix small mistakes in your script (for perfect grading)
✔ or convert it into GitHub README submission format
✔ or help you understand `runuser` + `-c` visually

Just tell me 👍
