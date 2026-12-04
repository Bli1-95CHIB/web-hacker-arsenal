# Web Hacker Arsenal 🥷💻

![Bash](https://img.shields.io/badge/Language-Bash-4EAA25?style=flat&logo=gnu-bash&logoColor=white)
![Platform](https://img.shields.io/badge/Platform-Linux%20%7C%20WSL-blue)
![Purpose](https://img.shields.io/badge/Purpose-Web%20Pentesting-red)

## 📖 Description
**Web Hacker Arsenal** is an automated Bash script designed to instantly provision a terminal-based web penetration testing environment. 

Built for speed and efficiency, this script eliminates the tedious process of manually installing dependencies and compiling tools. Whether you are spinning up a fresh WSL instance or a new cloud VPS, running this script ensures your entire offensive toolkit is ready in minutes.

*No GUI required. Pure terminal dominance.*

## ⚙️ What Gets Installed

The script automatically installs and configures the following tools, mapped to the Cyber Kill Chain:

**🛰️ Reconnaissance (Passive & Active)**
* `subfinder` - Fast passive subdomain enumeration.
* `httpx` - HTTP probing and technology fingerprinting.
* `katana` - Next-generation web crawling.
* `dnsx` - Fast DNS toolkit.
* `gau` - Fetch known URLs from AlienVault, Wayback Machine, etc.
* `nmap` - Network mapping and port scanning.

**🔍 Fuzzing & Discovery**
* `ffuf` - Fast web fuzzer (Directories, parameters).
* `Arjun` - HTTP parameter discovery suite.

**💉 Exploitation**
* `sqlmap` - Automatic SQL injection and database takeover.
* `Dalfox` - Powerful XSS scanner and parameter analysis.
* `jwt_tool` - A toolkit for testing, tweaking, and cracking JWT tokens.
* `tplmap` - Server-Side Template Injection (SSTI) exploitation.

**🔐 Post-Exploitation & Secrets**
* `Trufflehog` - Find and verify leaked credentials.
* `Nuclei` - Fast vulnerability scanner based on templates.

**🛠️ Terminal Essentials**
* `zsh`, `tmux`, `fzf`, `jq`, `micro`, `git`, `curl`.

---

## 🚀 Installation Guide

**1. Clone the repository:**
    git clone https://github.com/Bli1-95CHIB/web-hacker-arsenal.git
    cd web-hacker-arsenal

**2. Make the script executable:**
    chmod +x install.sh

**3. Run the installer:**
    ./install.sh

*(Note: You will be prompted for your `sudo` password. The script will install system packages, compile Go binaries, install Python libraries, and download Nuclei templates).*

**4. Refresh your shell environment:**
    source ~/.zshrc

---

## ⚠️ Manual Steps Required

Because of API keys or GUI requirements, the following must be installed/configured manually:

* **Burp Suite Pro / Caido:** Download and install the GUI on your host Windows machine.
* **Shodan / Censys:** You must create accounts and configure your API keys in their respective CLI tools.
* **Hashcat:** Usually requires specific GPU drivers and manual installation for optimal performance. (`sudo apt install hashcat` is fine for CPU, but GPU is required for real cracking).

## ⚠️ Disclaimer
This toolkit is provided for educational purposes and authorized security testing only. Do not use these tools against targets you do not own or have explicit, written permission to test. The author is not responsible for any misuse or damage caused by these tools.
