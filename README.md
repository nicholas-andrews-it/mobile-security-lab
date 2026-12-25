# 📱🔐 Mobile Security & Home Network Lab

A hands-on, self-directed project: I took a low-cost Android phone and turned it into a portable **Linux + network-analysis workstation** — learning Android internals, Linux, and network reconnaissance along the way.

> **All work was performed on my own device and my own network, for educational purposes.**

## 🎯 What I did
- **Unlocked the bootloader** of a Unisoc-based Android phone and learned A/B partition layouts, `fastboot`, and the Android boot process.
- **Rooted the device with Magisk** by patching and flashing the boot image; verified root with a `uid=0` shell.
- **Installed a full Debian Linux environment** on the phone (Termux + `proot-distro`) with `nmap`, Python, and `git`.
- **Wrote a Bash network toolkit** (`net-toolkit.sh`) to scan my home network, enumerate open ports, ping hosts, and resolve websites.
- **Practiced network reconnaissance ethically** with `nmap` against my own network and the public, authorized `scanme.nmap.org` host.
- **Hardened the device**: blocked ~92,000 ad/tracker domains system-wide and removed bloatware.

## 🧰 Skills demonstrated
Linux (Debian) · Android internals (bootloader, fastboot, partitions, Magisk) · Network scanning with `nmap` · Bash scripting · Methodical troubleshooting · Privacy & security hardening

## ▶️ The toolkit
`net-toolkit.sh` — a Bash menu tool I wrote. Run it with `bash net-toolkit.sh`.

## ⚖️ Ethics & scope
Everything here was done on **hardware I own** and **a network I control**, plus nmap's **public, authorized** practice host. Scanning systems you don't own or have permission to test is illegal — this project stays within legal, educational boundaries.

## 🚀 What's next
Pursuing an entry-level IT certification (CompTIA A+ / Google IT Support) and documenting additional labs.

_Lab maintained from a WSL2 Ubuntu environment on my home PC._
