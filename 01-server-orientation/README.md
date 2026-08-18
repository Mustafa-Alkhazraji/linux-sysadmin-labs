# Lab 01 - Server Orientation

## 📝 Mission
You have just been assigned a newly provisioned server (`srv-app-01`). The previous administrator left a configuration file for a legacy application, but placed it inside a **hidden directory** within the `/opt` path.

## 🎯 Objectives
1. Navigate the server and identify your current working directory (`pwd`).
2. Go to the `/opt` directory and locate the hidden directory.
3. Read the contents of the `config.yml` file located inside this hidden directory.
4. Inside the file, you will find a "FLAG" (a string starting with the word FLAG).
5. Create a file named `evidence.txt` in your home directory (`/home/vagrant/`).
6. Paste the FLAG inside the `evidence.txt` file.

## 🚫 Rules
* Do not peek into the `provision.sh` file to find the solution! Use Linux commands to discover the file.
* Suggested commands to explore: `cd`, `ls`, `cat`, `pwd`.

## ✅ Validation
Once you complete the mission, run the validation script:
bash /vagrant/validate.sh

