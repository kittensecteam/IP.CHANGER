A Termux based Tor IP rotator built for cyber security learning, privacy research, authorised penetration testing and network analysis. This tool starts Tor on your Android phone, automatically requests a new Tor identity every few seconds and shows every new IP address in your terminal in real time.
![Have a look👀](.//Screenshot_2026-05-24-13-26-02-261_com.termux-edit.jpg) 

## 📌 About The Tool

**STRANGER IP Rotator** (`ip.sh`) is a lightweight bash script for Termux. It runs a local Tor client, keeps changing your Tor exit IP at a fixed interval and prints the current IP so you can see the change live.

## 🎯 What Is It Used For?

- Learning how Tor, SOCKS5 proxies and IP rotation work
- Testing how a website or service behaves when requests come from changing IP addresses (on systems you own or have permission to test)
- Hiding your real public IP from the websites you visit during research and practice labs
- Routing Termux tools like `nmap`, `curl` or `sqlmap` through Tor using `proxychains4`
- Practicing in cyber security labs and CTF style environments

## ⚙️ How It Works

1. **Auto setup** - On the first run the script checks and installs everything it needs (`tor`, `curl`, `proxychains-ng`). No manual package installation is required.
2. **Tor starts** - It creates a private Tor config with a SOCKS5 proxy (`127.0.0.1:9050`), an HTTP proxy (`127.0.0.1:8118`) and a control port protected by a random password generated on every run.
3. **Bootstrap** - It waits until Tor is fully connected (Bootstrapped 100%).
4. **IP rotation loop** - Every few seconds (6 seconds by default) it sends a `NEWNYM` signal to Tor to request a new identity, then checks your current IP through a fresh Tor circuit and prints it in red.
5. **Clean exit** - Press `Ctrl+C` and the script stops Tor and releases the wake lock.

## ✨ Features

- Automatic installation of required packages and dependencies
- New IP shown in red colour in the terminal
- Custom rotation interval (default 6 seconds)
- Works with the Android Wi-Fi proxy setting for browser traffic
- Works with `proxychains4` for Termux command line tools
- Keeps Termux awake while running (wake lock)
- Random control password on every run

## 📥 Installation

```
pkg update && pkg upgrade
```

```
pkg install git
```

```
git clone https://github.com/kittensecteam/YOUR-REPO-NAME.git
```

```
cd YOUR-REPO-NAME
```

```
bash ip.sh
```

To use a custom interval (for example 10 seconds):

```
bash ip.sh 10
```

> The first run takes a little longer because it installs the required packages and Tor needs 30 to 90 seconds to connect.

## 🌐 Route Your Phone Traffic Through Tor

**Browser and apps that follow the proxy (Wi-Fi only):**

1. Start the tool with `bash ip.sh` and wait for **Tor ready**
2. Go to **Settings → Wi-Fi → your network → Modify → Advanced → Proxy: Manual**
3. Hostname: `127.0.0.1` and Port: `8118`
4. Save and open `check.torproject.org` to confirm
5. When you stop the tool, set the proxy back to **None**

**Termux tools:**

```
pkg install proxychains-ng
```

```
proxychains4 nmap -sT -Pn target.com
```

## ⚠️ Limitations

- The Wi-Fi proxy method works on Wi-Fi only, not on mobile data
- Some apps ignore the system proxy and connect directly with your real IP
- Tor limits identity changes to about once every 10 seconds, so a faster interval will not always give a different IP
- Each request over Tor can take a few seconds, so the real interval can be longer than the one you set
- Some websites block Tor exit IPs and the connection speed is slower than normal
- This tool does **not** make you 100% anonymous. Logins, cookies, browser fingerprint and your device identity can still reveal you

## 🛑 Disclaimer

This tool is made for **educational purposes and authorised testing only**. Only test systems that you own or have written permission to test. The developer is not responsible for any misuse or damage caused by this tool.

<div align="center">

![Have a look👀](.//Screenshot_2026-05-24-13-26-02-261_com.termux-edit.jpg) 

### 🛡️ Cybersecurity Researcher • Ethical Hacker • Security Explorer • Open Source Developer

<br>

<a href="https://github.com/kittensecteam">
<img src="https://img.shields.io/badge/GitHub-181717?style=for-the-badge&logo=github&logoColor=white"/>
</a>

<a href="https://www.instagram.com/ceo.kittensec">
<img src="https://img.shields.io/badge/Instagram-E4405F?style=for-the-badge&logo=instagram&logoColor=white"/>
</a>

<a href="https://x.com/thebaidar">
<img src="https://img.shields.io/badge/X-000000?style=for-the-badge&logo=x&logoColor=white"/>
</a>

<a href="https://www.facebook.com/share/1JbumLyrUs/">
<img src="https://img.shields.io/badge/Facebook-1877F2?style=for-the-badge&logo=facebook&logoColor=white"/>
</a>

<a href="https://whatsapp.com/channel/0029VbBHZK35fM5TATDGil3o">
<img src="https://img.shields.io/badge/WhatsApp-25D366?style=for-the-badge&logo=whatsapp&logoColor=white"/>
</a>

<br><br>

<img src="https://readme-typing-svg.demolab.com?font=JetBrains+Mono&weight=600&size=24&duration=3500&pause=1200&color=808080&center=true&vCenter=true&width=900&lines=Cybersecurity+Researcher;Ethical+Hacker;Penetration+Tester;Python+Developer;Open+Source+Developer;Bug+Bounty+Learner;OSINT+Researcher;Always+Learning+New+Things..." alt="Typing SVG"/>

</div>
