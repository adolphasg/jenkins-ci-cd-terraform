#!/bin/bash

# Update all system packages to the latest version
sudo yum update -y

# Download the Jenkins repository file and save it to the yum repos directory
sudo wget -O /etc/yum.repos.d/jenkins.repo https://pkg.jenkins.io/redhat-stable/jenkins.repo

# Import the Jenkins repository GPG key for package verification
sudo rpm --import https://pkg.jenkins.io/redhat-stable/jenkins.io-2023.key

# Upgrade all packages to the latest version (again, in case new repos added updates)
sudo yum upgrade -y

# Install Amazon Corretto 17 (OpenJDK 17) development kit, required for Jenkins
sudo yum install java-17-amazon-corretto-devel -y

# Install Jenkins
sudo yum install jenkins -y

# Enable Jenkins to start on system boot
sudo systemctl enable jenkins

# Start the Jenkins service immediately
sudo systemctl start jenkins