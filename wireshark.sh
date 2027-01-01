#!/usr/bin/env bash
# Open a training capture in Wireshark
# Tool: wireshark | Chapter: 15
# Author: Dena Abu Laila - github.com/denaabulaila
# Ethical Hacking Diploma
# For authorised training only.
#
# This file works alone: no other file is needed.
#   bash wireshark.sh             run the exercise
#   bash wireshark.sh --install   install only this tool (Kali Linux)
set -uo pipefail

# ---------- setup ----------
HERE=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
if [ -f "$HERE/../lab.sh" ]; then OUT=$(cd "$HERE/.." && pwd)/results; else OUT="$HERE/results"; fi
LABS="$OUT/files"       # training files of this exercise are written here
if [ -t 1 ]; then B=$'\e[1;36m'; Y=$'\e[33m'; R=$'\e[31m'; N=$'\e[0m'; else B=; Y=; R=; N=; fi

banner() {
  printf '%s\n' "$B============================================================" \
    "  Ethical Hacking Diploma  |  Author: Dena Abu Laila" \
    "  Chapter $1: $2" \
    "============================================================$N"
}
note() { printf '%s\n' "${Y}[*] $*$N" >&2; }
die()  { printf '%s\n' "${R}[!] $*$N" >&2; exit 1; }
show() {    # print a command the student can copy, then run it
  local a line=
  for a in "$@"; do
    case "$a" in as_root) a=sudo ;; ''|*[!A-Za-z0-9_./:=,@%+-]*) a="'$a'" ;; esac
    line+=" $a"
  done
  printf '\n%s$%s%s\n' "$B" "$line" "$N" >&2; "$@"
}
as_root() { if [ "$(id -u)" = 0 ]; then "$@"; else sudo "$@"; fi; }
need() { command -v "$1" >/dev/null 2>&1 || die "$1 is not installed. Run: sudo apt install ${2:-$1}"; }

banner 15 "Open a training capture in Wireshark"
case "${1:-}" in
  --install) grep -qi '^ID=kali' /etc/os-release || die "The installer is for Kali Linux."
    note "Packages: wireshark. apt shows the size and asks before it installs."
    show as_root apt-get update && show as_root apt-get install wireshark; exit ;;
  -h|--help) sed -n '2,10s/^# \{0,1\}//p' "${BASH_SOURCE[0]}"; exit ;;
esac
mkdir -p "$OUT" "$LABS" || die "Cannot write to $OUT"

# ---------- training files ----------
base64 -d <<'EOF_LAB' | gunzip > "$LABS/arp_spoof.pcap"
H4sIAAAAAAAC/7tyeNNCJgYWBhj4/5+BgRFICzAsyQTxtaD4PxhwMKifYWDmYGNg5GBgYwGRIP6B
FRbpEN1AFqMgmk6IGi4GdRAbppMJwgepR5ghhFUnkFwF1AXXCeGj6hRG0wm1DZfOdITtImTbKUq2
nWJk2ylOtp0SZNspSbadUmTbKU22nQDyxIeP0AIAAA==
EOF_LAB
base64 -d <<'EOF_LAB' | gunzip > "$LABS/http_login.pcap"
H4sIAAAAAAAC/52SwUsbQRTG3yRBZDGghYIVkTmUWrCbGFNLCAgBqewh4EJDb6Vs3EncsplZdjdd
vSnorf9Ae6rQQq/1KpKARwuF0lsvnttLaKGHDZi+yay01Vx04O2yO29+73vfvK8nhwcpyMDFGgwA
CL4n4Z0jv9eS0GAen+Mw/wnS4/AYoASkApUpo9/9UGpikM/fYBnunmdmFohC4BrzhB9abtq16vIf
kdSzHMBTUKF4F2ykGgn1hyRKMiwj9+HJ7ZmF3R1JGEXtTqgd8gAyeKYhq3SeATwCFVjlCFL/aL8/
rDJmfEy0N04pmJhoS7qZinu/z5UDb1/9RxmeV6xLlMZQq4kcSO9hMjNvxb1fjqLsHN1AC0PSvjmJ
lBeK8vw7wCmouEI5TiizIynTcW8uxs7Wn9Ro3hVNh1OjVjPzhVwhqxkiCMtUWZpDS7PaquAh46Fe
2/ZYmVqe5zobVugInt/SoyjSG8Jv6W3fZXxD2Mz+e6DKeDPcLNNiKatltXbAfG612EoQtm3cvudZ
QRAJ316pWnV9nbvbemGpKFur3CHgoVpvlM31pLXoks37mBzL1r5M49wk7dDi4hJdE22OqqpCqS7T
/KZosasyF6VKWZ8a5PoXhIamO+ZU3Pv5Rl3Q4CW5/rB0MLk/pLxWlLP3N9DSR1JXDouk/AFpVugr
0wMAAA==
EOF_LAB
base64 -d <<'EOF_LAB' | gunzip > "$LABS/syn_scan.pcap"
H4sIAAAAAAAC/52Wz0sUYRjHn/nhauEhrF1ZkNZAyIsdAkUJbC+B4MEBr4V1UOqitxAF8ygouBBh
lLEFCRV00U4uy0qB/gNCHoTSOrTjru66joKX9X3e95kn6vbMwOyyh/nw/Xzny85sf1t9Z4ML4VGv
A1jq+wq8f4K/e+hsgps5sNXnJ7Ca4B5AJ1hpSMcG1jY+9I6qc2yrF+IAzh+8yrPPK2dZQ/l56x+K
vt6w/qOMIQniigNX5xSp6LWcV37HDKXwIEKWos7iqizLhvJ2QUhJMAWN3hjKbE5klGAjXxu5hjLi
R8jis9ErQ0knLRmllSlo9NpQ2gcsiVErGx1oI9tQ6k8jZDlgo5e0lxUhJckU+y+lsC0ySrJRCY1+
1Q0l69jyLCU2ekF7uS2kdDMFjaZpL49siVE3G5W10b6h3M1EyFJmo0naS0FI8ZiCRiO0l7LIyGOj
Q220aSg/2hx5lkM2um8oG4NCyjhT0ChNe5lyJEbjaISHc+RdU5Qu2stHYZYJJHCWfkN5uCPKMsHt
VnS7K7SXRleepcLt3qG99Agp80xBoxv0PBp1JUbzbFTVRnO0l+cRslTZ6Drt5auQssgUNGqjvVRF
Rou8l2O9l0uG8qy9QZTFyiEhzBIc0V6GGgRZrBxnqWGWYJf2MiPMkkcCZykZSuqzKEue7/QJ3un9
YdrLboQsJ+GdDoq0l8sxEcXZY4oyqm3R86gvJjBy9rjdANutfaH3l8eyLM0+EsIsfp72siTJ0uxz
u6fY7vcO2stmhCynYbv+Or2/BDJKKsMUZbSToL10NAqMUhlu9wzbVX+UcAGi0cGoCAsAAA==
EOF_LAB

# ---------- exercise ----------
need wireshark
F="${1:-$LABS/http_login.pcap}"; [ -f "$F" ] || die "File not found: $F"
note 'Try these filters:  http.request.method=="POST"   |   tcp.flags.syn==1 && tcp.flags.ack==0   |   arp.opcode==2'
note "Other captures: $LABS/syn_scan.pcap and $LABS/arp_spoof.pcap"
show wireshark -r "$F"
