echo "This script will check if Cockpit is installed and install it if necessary. Do you want to continue? (y/n)"
read response
if [[ "$response" != "y" ]]; then
    exit 0
fi

if ! command -v cockpit &> /dev/null; then
    echo "Cockpit not found, installing..."
	
    sudo apt-get update
	cd ~
	mkdir cockpit
	cd cockpit
	curl -LO https://github.com/45Drives/cockpit-identities/releases/download/v0.1.12/cockpit-identities_0.1.12-1focal_all.deb
	curl -LO https://github.com/45Drives/cockpit-file-sharing/releases/download/v4.2.8/cockpit-file-sharing_4.2.8-1focal_all.deb
	wget https://github.com/45Drives/cockpit-navigator/releases/download/v0.5.10/cockpit-navigator_0.5.10-1focal_all.deb
	sudo apt install -y cockpit ./cockpit-identities_0.1.12-1focal_all.deb ./cockpit-navigator_0.5.10-1focal_all.deb ./cockpit-file-sharing_4.2.8-1focal_all.deb

	cd ../
	rm -r cockpit
	if ! command -v ufw &> /dev/null; then
		sudo apt-get install -y ufw
	fi
	sudo ufw allow 9090
    if [[ $? -ne 0 ]]; then
        echo "Cockpit installation failed."
        exit 1
    else
        echo "Cockpit installation completed successfully."
    fi
else
    echo "Cockpit is already installed."
fi