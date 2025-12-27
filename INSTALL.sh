#!/bin/bash
sudo torsocks dnf update -y
sudo torsocks dnf install https://download1.rpmfusion.org/nonfree/fedora/rpmfusion-nonfree-release-$(rpm -E %fedora).noarch.rpm -y
sudo torsocks dnf install https://download1.rpmfusion.org/free/fedora/rpmfusion-free-release-$(rpm -E %fedora).noarch.rpm -y
sudo torsocks dnf copr enable wojnilowicz/ungoogled-chromium -y
sudo torsocks dnf copr enable balamurali27/betterlockscreen -y
sudo torsocks dnf copr enable maveonair/jetbrains-mono-nerd-fonts -y
curl -fsSL https://repo.librewolf.net/librewolf.repo | pkexec tee /etc/yum.repos.d/librewolf.repo
sudo torsocks dnf install flatpak -y
flatpak remote-add --if-not-exists flathub https://dl.flathub.org/repo/flathub.flatpakrepo

sudo torsocks dnf install jetbrains-mono-nerd-fonts fontawesome-fonts fontawesome-fonts-web -y
fc-cache -fv

sudo torsocks dnf install git nano curl wget btop nvtop cargo -y
sudo torsocks dnf install qt5ct qt6ct kvantum -y

sudo torsocks dnf install xorg-x11-server-Xorg xinit xorg-x11-xinit-session -y
sudo torsocks dnf install bspwm sxhkd polybar dunst sddm numlockx -y
sudo torsocks dnf install feh nitrogen rofi alacritty matugen -y
sudo torsocks dnf install xautolock betterlockscreen lxpolkit -y
sudo torsocks dnf install thunar cava mpv swayimg -y
sudo torsocks dnf install flameshot rofi-power-menu xdotool wmctrl -y
sudo torsocks dnf install brightnessctl playerctl wireplumber pipewire-utils -y

sudo torsocks dnf install stow -y

stow .
