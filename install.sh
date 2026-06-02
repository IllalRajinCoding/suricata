#!/bin/bash

set -e

echo "[+] Updating package list..."
sudo apt-get update

echo "[+] Installing required packages..."
sudo apt-get install -y software-properties-common

echo "[+] Adding Suricata stable repository..."
sudo add-apt-repository -y ppa:oisf/suricata-stable

echo "[+] Updating repositories..."
sudo apt-get update

echo "[+] Installing Suricata..."
sudo apt-get install -y suricata

echo "[+] Checking Suricata version..."
suricata --build-info

echo "[+] Suricata installation completed successfully!"
