# Windows Activation Toolkit

## 📌 Overview

Windows Activation Toolkit is a batch-based utility designed to help users manage Windows activation tasks easily through a simple command-line menu interface.

---

## ⚙️ Features

* ✅ Extend Windows trial period
* 🔑 Activate Windows using a genuine product key
* ⚠️ Third-party activation option (use at your own risk)
* 🧹 Remove previously installed product key
* 👨‍💻 Developer information section

---

## 🚀 How to Use

1. Download or copy the script into a `.bat` file
2. Right-click the file and select **"Run as Administrator"**
3. Choose an option from the menu by entering a number (1–6)

---

## 📋 Menu Options

### 1. Windows Trial

* Extends the Windows trial period using:

  ```
  slmgr.vbs /rearm
  ```
* Requires system restart after execution

---

### 2. Activate with Genuine Key

* Prompts user to enter a valid Windows license key
* Installs and activates the key using:

  ```
  slmgr.vbs /ipk <KEY>
  slmgr.vbs /ato
  ```

---

### 3. Free Activation (Use at Your Own Risk)

* Attempts activation using public KMS servers
* Cycles through multiple servers if connection fails
* ⚠️ Not recommended for official or legal use

---

### 4. Remove Previous Key

* Uninstalls current product key:

  ```
  slmgr.vbs /upk
  ```
* Clears key from registry:

  ```
  slmgr.vbs /cpky
  ```

---

### 5. Developer Info

* Displays developer details and GitHub profile

---

### 6. Exit

* Closes the toolkit

---

## ⚠️ Disclaimer

* This tool is intended for **educational purposes only**
* Using third-party activation methods may violate Microsoft’s terms of service
* The developer is **not responsible** for any misuse or damage

---

## 👨‍💻 Developer

**Name:** Rehan Khan
**GitHub:** https://github.com/rehankhanitsp/rehankhanitsp

---

## 📝 Requirements

* Windows Operating System
* Administrator privileges
* Internet connection (for activation)

---

## 📌 Notes

* Always prefer genuine licenses for security and reliability
* Some antivirus programs may flag this script due to activation commands

---

## ⭐ Support

If you like this project, consider giving it a ⭐ on GitHub!
