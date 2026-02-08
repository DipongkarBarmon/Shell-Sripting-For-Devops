#!/bin/bash


code_clone(){
  if [ -d "Devops" ]; then
        echo "Repository already cloned"
    else
        echo "Cloning the Node app..."
        git clone https://github.com/DipongkarBarmon/Devops.git
    fi
}

install_requirements(){
   echo "installing dependencies!"
   sudo apt-get update
   sudo apt-get install -y docker.io nginx docker-compose-plugin

}

required_restarted(){
    
  echo "Starting and enabling services..."
   
  sudo systemctl start docker
  sudo systemctl enable docker
  sudo systemctl start nginx
  sudo systemctl enable nginx
  
  # Add current user to docker group (for rootless docker usage)
  if ! groups $USER | grep -q '\bdocker\b'; then
      echo "Adding $USER to docker group..."
      sudo usermod -aG docker $USER
      echo "NOTE: You'll need to logout/login for docker group to take effect."
      echo "For now, the script will use sudo for docker commands."
  fi
  
  # Verify docker is accessible
  echo "Verifying Docker daemon..."
  if ! docker ps >/dev/null 2>&1; then
      if sudo docker ps >/dev/null 2>&1; then
          echo "Docker daemon is running (accessible with sudo)."
      else
          echo "ERROR: Docker daemon is not running properly!"
          exit 1
      fi
  else
      echo "Docker daemon is running and accessible!"
  fi

}

deploy(){
   echo "Deploying project..."
   cd Devops/First || { echo "Folder Devops/First not found"; exit 1; }
   
   # Check if we can run docker without sudo
   if docker ps >/dev/null 2>&1; then
       docker compose -f docker-compose.yml -f docker-compose.dev.yml up -d --scale node-app=2
   else
       echo "Running docker with sudo..."
       sudo docker compose -f docker-compose.yml -f docker-compose.dev.yml up -d --scale node-app=2
   fi
} 

echo "*********** DEPLOYMENT STARTED ***********"

code_clone 

if ! install_requirements; then
 echo "Installation failed"
 fi

if ! required_restarted; then
 echo "Restart failed"
 exit 1
 fi

deploy

echo "*********** DEPLOYMENT COMPLETED ***********"
