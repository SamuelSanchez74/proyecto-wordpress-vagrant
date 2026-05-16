#!/bin/bash

apt-get update
apt-get install -y docker.io docker-compose git

cd /home/vagrant

if [ ! -d "repo" ]; then
  git clone https://github.com/SamuelSanchez74/proyecto-wordpress-vagrant.git repo
else
  cd repo
  git pull
fi

cd /home/vagrant/repo
docker-compose up -d