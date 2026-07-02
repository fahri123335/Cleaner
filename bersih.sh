#!/bin/bash

echo -e "\n\e[1;31m[!] Memulai proses pembersihan jejak ekstrim...\e[0m"
sleep 1

# 1. Hapus file hasil scan massal di folder aktif
echo -e "\e[1;33m[-] Menghapus file target dan hasil saringan...\e[0m"
rm -f Params.txt valid.txt cpanel_targets.txt nmap_output.txt web_hidup.txt cpanel_bersih.txt valid.txt.*

# 2. Sikat abis log bawaan sqlmap dan ghauri di system
echo -e "\e[1;33m[-] Membabat habis log dan cache sqlmap/ghauri...\e[0m"
rm -rf ~/.ghauri/
rm -rf ~/.local/share/sqlmap/
sudo rm -rf ~/.sqlmap/ 2>/dev/null

# 3. Bersihkan cache httpx dan tool projectdiscovery lainnya
rm -rf ~/.config/projectdiscovery/

# 4. Hancurkan total history terminal (Bash & Zsh)
echo -e "\e[1;33m[-] Menghilangkan riwayat ketikan terminal...\e[0m"
history -c
cat /dev/null > ~/.bash_history
cat /dev/null > ~/.zsh_history

echo -e "\e[1;32m[+] Bersih total tanpa sisa! Aman, silakan rebahan.\e[0m\n"
sleep 1
