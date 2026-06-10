# JWT Secret Key Cracker Automation Script

A lightweight, interactive Bash script designed to streamline the process of auditing and cracking JSON Web Token (JWT) signature secrets. This script acts as an automated wrapper for Hashcat, saving manual setup time during penetration testing assessments.

## 🚀 Features
* **Interactive CLI:** Simple prompts guide the user through token submission.
* **Automated Parsing:** Automatically dumps the full session key into a workspace file.
* **Native Tooling:** Directly leverages Hashcat's specialized JWT cracking mode (`16500`).

## 📋 Prerequisites
This tool requires a Linux environment (tested on Kali Linux) with the following assets:
* **Hashcat** (v6.0.0 or higher recommended)
* **RockYou Wordlist** located at `/usr/share/wordlists/rockyou.txt`

## 💻 Installation & Usage

1. **Clone the repository:**
   ```bash
   git clone https://github.com
   cd jwt-token-cracker-bash
   ```

2. **Grant execution permissions:**
   ```bash
   chmod +x project4.sh
   ```

3. **Execute the script:**
   ```bash
   ./project4.sh
   ```

## ⚙️ Internal Workflow
When executed, the automation follows these steps:
1. Prompts for verification to proceed.
2. Captures the complete `header.payload.signature` string.
3. Outputs the token to a local `jwt.txt` file.
4. Executes the following core audit command:
   ```bash
   hashcat -m 16500 jwt.txt /usr/share/wordlists/rockyou.txt
   ```

## ⚠️ Disclaimer
This repository is created strictly for educational purposes, authorized security auditing, and defensive research. Running dictionary attacks against infrastructure or tokens without explicit permission from the asset owner is strictly prohibited and illegal.
