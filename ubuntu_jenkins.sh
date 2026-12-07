#!/bin/bash

set -e

sudo apt update
sudo apt install fontconfig openjdk-21-jre -y
java -version

sudo wget -O /etc/apt/keyrings/jenkins-keyring.asc \
  https://pkg.jenkins.io/debian-stable/jenkins.io-2026.key
echo "deb [signed-by=/etc/apt/keyrings/jenkins-keyring.asc]" \
  https://pkg.jenkins.io/debian-stable binary/ | sudo tee \
  /etc/apt/sources.list.d/jenkins.list > /dev/null

sudo apt update
sudo apt install -y jenkins
sudo systemctl start jenkins
sudo systemctl enable jenkins
sudo systemctl status jenkins


#sudo mkdir -p /var/tmp_disk
#sudo chmod 1777 /var/tmp_disk
#sudo mount --bind /var/tmp_disk /tmp
#echo '/var/tmp_disk /tmp none bind 0 0' | sudo tee -a /etc/fstab
#sudo systemctl mask tmp.mount
#df -h /tmp
#sudo systemctl restart Jenkins
