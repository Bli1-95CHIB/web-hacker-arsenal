#!/bin/bash

echo "[*] Starting Web Hacker Arsenal Installation..."

# 1. Update system and install basic dependencies
echo "[*] Installing system packages (apt)..."
sudo apt update
sudo apt install -y git curl wget jq fzf tmux zsh micro nmap netcat-openbsd python3-pip golang-go

# 2. Install Go-based tools (ProjectDiscovery & others)
# We set the Go path so the terminal knows where to find them
export GOPATH=$HOME/go
export PATH=$PATH:$GOPATH/bin
echo 'export GOPATH=$HOME/go' >> ~/.zshrc
echo 'export PATH=$PATH:$GOPATH/bin' >> ~/.zshrc

echo "[*] Installing Go tools (this will take a few minutes)..."
go install -v github.com/projectdiscovery/subfinder/v2/cmd/subfinder@latest
go install -v github.com/projectdiscovery/httpx/cmd/httpx@latest
go install -v github.com/projectdiscovery/katana/cmd/katana@latest
go install -v github.com/projectdiscovery/dnsx/cmd/dnsx@latest
go install -v github.com/projectdiscovery/nuclei/v3/cmd/nuclei@latest
go install -v github.com/projectdiscovery/interactsh/cmd/interactsh-client@latest
go install -v github.com/ffuf/ffuf/v2@latest
go install -v github.com/hahwul/dalfox/v2@latest
go install -v github.com/lc/gau/v2/cmd/gau@latest

# 3. Install Python-based tools (Pro Way)
echo "[*] Installing Python tools (via pipx)..."
sudo apt install -y pipx
pipx ensurepath
pipx install sqlmap
pipx install trufflehog

# 4. Clone GitHub Repositories (Tools not in package managers)
echo "[*] Cloning GitHub repositories..."
# jwt_tool
git clone https://github.com/ticarpi/jwt_tool.git
# tplmap (SSTI)
git clone https://github.com/epinna/tplmap.git
# Arjun (Parameter discovery)
git clone https://github.com/s0md3v/Arjun.git
# jsleak
git clone https://github.com/channyein1337/jsleak.git

# 5. Setup Nuclei Templates
echo "[*] Updating Nuclei templates..."
nuclei -update-templates

echo "[+] Installation Complete! Run 'source ~/.zshrc' to update your path."
echo "[!] Reminder: You still need to manually configure Shodan, Censys, and install Burp Suite Pro on Windows."

# --- WEAPONS CHECK ---
echo -e "\n[*] Running Weapons Check..."

# Array of standard command-line tools
declare -a tools=("git" "curl" "jq" "tmux" "micro" "nmap" "nc" "subfinder" "httpx" "katana" "dnsx" "gau" "ffuf" "dalfox" "nuclei" "interactsh-client" "sqlmap" "trufflehog" "hashcat")

for tool in "${tools[@]}"; do
    if command -v $tool &> /dev/null; then
        echo -e "\e[32m[+] $tool is ready.\e[0m"
    else
        echo -e "\e[31m[-] $tool is MISSING.\e[0m"
    fi
done

# Array of cloned Python scripts
declare -a py_tools=("jwt_tool/jwt_tool.py" "tplmap/tplmap.py" "Arjun/arjun.py" "jsleak/jsleak.py")

echo -e "\n[*] Checking cloned Python tools..."
for py_tool in "${py_tools[@]}"; do
    if [ -f "$py_tool" ]; then
        echo -e "\e[32m[+] $py_tool is ready.\e[0m"
    else
        echo -e "\e[31m[-] $py_tool is MISSING.\e[0m"
    fi
done

echo -e "\n[*] Weapons Check Complete."
