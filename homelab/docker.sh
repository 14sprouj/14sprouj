# confirm Docker installation
echo "This script will check if Docker is installed and install it if necessary. Do you want to continue? (y/n)"
read response
if [[ "$response" != "y" ]]; then
    exit 0
fi

if ! command -v docker &> /dev/null; then
    echo "Docker not found, installing..."
else
    echo "Docker is already installed."
    exit 0
fi

apt install -y ca-certificates curl

# Add Docker's official GPG key:
sudo apt-get update
sudo install -m 0755 -d /etc/apt/keyrings
sudo curl -fsSL https://download.docker.com/linux/ubuntu/gpg -o /etc/apt/keyrings/docker.asc
sudo chmod a+r /etc/apt/keyrings/docker.asc

# Add the repository to Apt sources:
echo "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.asc] https://download.docker.com/linux/ubuntu $(. /etc/os-release && echo "$VERSION_CODENAME") stable" | sudo tee /etc/apt/sources.list.d/docker.list > /dev/null
sudo apt-get update
sudo apt-get install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose apparmor apparmor-utils
sudo apt-get update

# Enable and start Docker service
sudo systemctl enable docker
sudo systemctl start docker

# Verify Docker installation
sudo docker --version
sudo docker run hello-world


if [[ $? -ne 0 ]]; then
    echo "Docker installation failed."
    exit 1
else 
	echo "Docker installation completed successfully."
fi

echo "Would you like to install Glances? (y/n)"
read response
if [[ "$response" == "y" ]]; then
    sudo apt-get install -y glances
    if [[ $? -ne 0 ]]; then
        echo "Glances installation failed."
        exit 1
    else
        echo "Glances installation completed successfully."
    fi
fi