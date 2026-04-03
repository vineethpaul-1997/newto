#!/bin/bash

echo "Updating system"
apt update -y

echo "Installing Java"
apt install openjdk-11-jdk -y

echo "Installing Tomcat"
apt install tomcat9 -y

echo "Starting Tomcat"
systemctl enable tomcat9
systemctl start tomcat9

echo "Installation completed" > /home/ubuntu/install.log