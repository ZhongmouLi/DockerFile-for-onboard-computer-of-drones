# !/bin/bash 
#
# update
sudo apt update && sudo apt upgrade -y

echo "install network tools"
sudo apt update && sudo apt install -y \
    curl gnupg gnupg2 lsb-release ca-certificates  \
    net-tools ccache iputils-ping g++ gawk iproute2 netcat-openbsd iproute2 iputils-ping\
    vim vim-gtk3 git cmake build-essential \
    make wget sudo g++ software-properties-common gdb lsof pkg-config tree\

    echo "install docker engine"
curl -fsSL https://get.docker.com -o get-docker.sh

sh get-docker.sh

sudo groupadd docker

sudo usermod -aG docker $USER

newgrp docker
