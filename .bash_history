systemctl --version
sudo apt update
sudo apt --fix-broken install
sudo dpkg --configure -a
sudo apt upgrade
sudo dpkg --remove --force-remove-reinstreq systemd-sysv systemd
sudo apt purge systemd-timesyncd systemd-resolved libpam-systemd libnss-systemd udev
sudo apt autoremove
sudo apt update
sudo apt install build-essential fakeroot dpkg-dev -y
sudo apt install equivs -y
exit 
