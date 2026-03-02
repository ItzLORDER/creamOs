#!/bin/ash

SCRIPT_PATH=$(cd "$(dirname "$0")" && pwd)
cd /
echo "Install started."
echo "Updating package manager..."
apk update
echo "Changing welcome text..."
echo "Welcome to Cream OS!" > /etc/motd
echo "Installing Instruments..."
echo "Installing clang..."
apk add clang && apk add build-base && apk add musl-dev
echo "Installing sudo..."
apk add sudo
echo "Installing nano..."
apk add nano
echo "Installing micro..."
apk add micro
echo "Installing vim..."
apk add vim
echo "Installing zsh..."
apk add zsh
echo "Changing shell..."
chsh -s /bin/zsh
echo "Shell changed."
echo "Installing python..."
apk add python3
echo "Installing git..."
apk add git
echo "Installing dependecies..."
apk add nano-syntax


# Checking
echo "Checking for problems..."
clang --version
echo "Current shell: ${SHELL}"
nano --version
python3 --version
echo "Checked."

# Management
echo "Setting nano..."
touch /root/.nanorc
echo 'include "/usr/share/nano/*.nanorc"' > /root/.nanorc
echo 'set linenumbers' >> /root/.nanorc
echo 'set autoindent' >> /root/.nanorc
echo 'set tabsize 4' >> /root/.nanorc
echo 'set tabstospaces' >> /root/.nanorc
echo 'set constantshow' >> /root/.nanorc
echo 'set cutfromcursor' >> /root/.nanorc
echo 'set mouse' >> /root/.nanorc
echo 'set breaklonglines' >> /root/.nanorc
echo 'set atblanks' >> /root/.nanorc
echo "OK."
echo "Setting..."
cd ~
git clone https://github.com/ItzLORDER/custom-profile.git
mv ~/custom-profile/profile /etc/
rm -r ~/custom-profile

# Finale stage
echo "Finalizing..."
mkdir ~/Applications
mkdir ~/Documents
mkdir ~/Shared
mkdir ~/Download
mkdir ~/Movies
mkdir ~/Music
mkdir ~/Notifications
mkdir ~/Pictures
mkdir ~/Podcasts
mkdir ~/Recordings
mkdir ~/Ringtones
mkdir ~/Sources
mkdir ~/Git
mkdir ~/Projects
mkdir ~/Games
mkdir ~/Services
mkdir /cream/
mv ${SCRIPT_PATH} /cream/
cd ~
git clone https://github.com/ItzLORDER/ww.git
mv ww/ww /usr/bin

echo "CreamOS V1"
echo "Install finished. Please, restart the application."
