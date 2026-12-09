#!/data/data/com.termux/files/usr/bin/bash
# STRANGER - Tor IP Rotator for Termux
# Made by SRTANGER from KITTENSECTEAM
# Usage: bash ip.sh [seconds]   (default 6)

INTERVAL=${1:-6}
G='\033[1;32m'; B='\033[1;34m'; R='\033[1;31m'; C='\033[1;36m'; N='\033[0m'
DIR="$HOME/.tor-rotator"
TORRC="$DIR/torrc"
LOG="$DIR/tor.log"

# ---------- Banner ----------
clear
echo -e "$R"
cat <<'EOF'
 ____ _____ ____      _    _   _  ____ _____ ____
/ ___|_   _|  _ \    / \  | \ | |/ ___| ____|  _ \
\___ \ | | | |_) |  / _ \ |  \| | |  _|  _| | |_) |
 ___) || | |  _ <  / ___ \| |\  | |_| | |___|  _ <
|____/ |_| |_| \_\/_/   \_\_| \_|\____|_____|_| \_\
EOF
echo -e "$N"
echo -e "${C}This tool is made by SRTANGER from KITTENSECTEAM.${N}\n"

# ---------- Auto-install ----------
need=()
command -v tor          >/dev/null || need+=(tor)
command -v curl         >/dev/null || need+=(curl)
command -v proxychains4 >/dev/null || need+=(proxychains-ng)

if [ ${#need[@]} -gt 0 ]; then
  echo -e "${G}[+] Installing required packages: ${need[*]}${N}"
  apt-get update -y >/dev/null 2>&1
  pkg install -y "${need[@]}" || {
    echo -e "${R}[!] Install failed. Check your internet connection and try again.${N}"
    exit 1
  }
  echo -e "${G}[+] All packages installed${N}\n"
fi

# ---------- Tor config ----------
mkdir -p "$DIR"
PASS=$(head -c 16 /dev/urandom | od -An -tx1 | tr -d ' \n')
HASH=$(tor --hash-password "$PASS" | tail -n 1)

cat > "$TORRC" <<EOF
SocksPort 9050
HTTPTunnelPort 8118
ControlPort 9051
HashedControlPassword $HASH
DataDirectory $DIR/data
EOF

pkill -x tor 2>/dev/null
sleep 1
tor -f "$TORRC" > "$LOG" 2>&1 &
TOR_PID=$!

command -v termux-wake-lock >/dev/null && termux-wake-lock

cleanup() {
  echo -e "\n${R}[-] Stopping Tor...${N}"
  kill "$TOR_PID" 2>/dev/null
  command -v termux-wake-unlock >/dev/null && termux-wake-unlock
  echo -e "${R}[!] Set your Wi-Fi proxy back to 'None', otherwise the internet will not work${N}"
  exit 0
}
trap cleanup INT TERM

# ---------- Wait for Tor ----------
echo -e "${G}[+] Starting Tor, please wait...${N}"
for i in $(seq 1 120); do
  grep -q "Bootstrapped 100%" "$LOG" && break
  sleep 1
done
grep -q "Bootstrapped 100%" "$LOG" || { echo -e "${R}[!] Tor did not start. See $LOG${N}"; cleanup; }

echo -e "${G}[+] Tor ready${N}"
echo -e "${B}[i] Wi-Fi proxy  : 127.0.0.1  port 8118${N}"
echo -e "${B}[i] SOCKS5 proxy : 127.0.0.1  port 9050${N}"
echo -e "${B}[i] Termux tools : proxychains4 <command>${N}\n"

new_identity() {
  exec 3<>/dev/tcp/127.0.0.1/9051 || return
  printf 'AUTHENTICATE "%s"\r\nSIGNAL NEWNYM\r\nQUIT\r\n' "$PASS" >&3
  cat <&3 >/dev/null
  exec 3>&-
}

get_ip() {
  # Random SOCKS login = fresh Tor circuit for this request
  curl -s --max-time 15 -x "socks5h://u$RANDOM:p$RANDOM@127.0.0.1:9050" https://api.ipify.org
}

# ---------- Main loop ----------
while true; do
  echo -e "${G}[+] Restarting Tor for new IP...${N}"
  new_identity
  IP=$(get_ip)
  echo -e "${B}[+] Current IP:${N}"
  if [ -n "$IP" ]; then
    echo -e "${R}${IP}${N}"
  else
    echo -e "${R}failed, retrying...${N}"
  fi
  sleep "$INTERVAL"
done
