# CSCI 4331 – Enterprise Network: Private Cloud, Firewall & Linux Server Lab

**Institution:** Kulliyyah of Information and Communication Technology (KICT), International Islamic University Malaysia (IIUM)  
**Course:** CSCI 4331 – Enterprise Network (Semester 2, 2024/2025)  
**Section:** 1 (Project 2)  
**Author:** 
1. Muhammad Afnan Hariz Bin Abdul Kahar 
2. Abdullah Alwafi Bin Mohd Aminudin
3. Aiman Kamil Bin Zainuddin
4. Muhammad Uzair Bin Mohammad Zakir
5. Eimran Hakeem Bin Uda Iskandar
6. Umar Bin Fauzan
7. Ahmad Fahmi Bin Mohd Zaki  
**Lecturer:** Dr. Zainab Senan Mahmod Attar Bashi  

---

## 1.0 Introduction
This project documents the design and implementation of a multi-node virtualized enterprise network built with limited physical resources. The architecture integrates:
- A **Private Cloud** platform (Nextcloud + MariaDB via Docker)
- A **Firewall & Routing Gateway** (Ubuntu + UFW)
- A **Linux Server** providing **DHCP** (`isc-dhcp-server`) and **Email** (`Postfix` & `Dovecot`) services
- An **End-User Client VM** to validate connectivity and service access

## 2.0 Objectives
1. **Build a Private Network:** Deploy interconnected virtual machines representing a Linux server, firewall/gateway, private cloud host, and client workstation.
2. **Enforce Basic Security Policies:** Configure host/gateway firewall rules to restrict unwanted traffic and control access to the private cloud.
3. **Validate Core Enterprise Services:** Test dynamic IP allocation (DHCP), local email delivery (SMTP/IMAP), and multi-user cloud storage access.

## 3.0 Network Topology & Addressing (Lab Reference)
| Node / Role | IP Address (Subnet) | Default Gateway | Key Services |
| :--- | :--- | :--- | :--- |
| **Private Cloud** | `192.168.123.107/24` | `192.168.123.200/24` | Docker, Nextcloud, MariaDB |
| **Firewall / Gateway** | `192.168.123.200/24` | `192.168.123.245/24` | UFW Filtering, Routing |
| **Linux Server** | `192.168.123.122/24` | `192.168.123.200/24` | `isc-dhcp-server`, Postfix, Dovecot |
| **Normal User (Client)** | `192.168.123.103/24` | `192.168.123.200/24` | Web Browser, DHCP Client |

---

## 4.0 Methodology & Implementation Summary

### 4.1 Private Cloud (Nextcloud + MariaDB via Docker)
1. Installed Docker Engine and Docker Compose on an Ubuntu virtual machine.
2. Created a `~/nextcloud-docker` directory containing a `docker-compose.yml` file defining `db` (`mariadb:10.6`) and `app` (`nextcloud`) services with persistent Docker volumes. *(Database passwords replaced with environment placeholders in the public repository.)*
3. Started the stack using `docker-compose up -d` and verified container health with `docker-compose ps`.
4. Added the lab VM IP addresses to `trusted_domains` inside Nextcloud's `config.php` and restarted the application container.
5. Created `admin` and standard user (`userone`, 5 GB quota) accounts via the Nextcloud web dashboard (`http://<CLOUD-IP>:8080`).

### 4.2 Firewall Configuration (UFW)
1. Installed and enabled Uncomplicated Firewall (`ufw`) on the gateway VM.
2. Set default policies:
   - `sudo ufw default deny incoming`
   - `sudo ufw default allow outgoing`
3. Allowed required management and web ports: `22` (SSH), `80` (HTTP), and `443` (HTTPS).
4. Configured targeted deny rules to block unwanted streaming/media traffic toward the private cloud IP (`1935/tcp` RTMP, `3478/udp` WebRTC, `5349/tcp` STUN/TURN, `4070/tcp` Spotify).
5. Verified active rule ordering with `sudo ufw status numbered`.

### 4.3 Linux Server (DHCP & Email Services)
- **Administration:** Created administrative user accounts and granted `sudo` privileges (`usermod -aG sudo <user>`).
- **DHCP Server (`isc-dhcp-server`):** Configured `/etc/dhcp/dhcpd.conf` to serve the `192.168.123.0/24` subnet with dynamic pool `192.168.123.100–192.168.123.105` and gateway `192.168.123.200`. Verified leases via `systemctl status isc-dhcp-server` and `journalctl -u isc-dhcp-server`.
- **Email Server (`Postfix` & `Dovecot`):** Installed `postfix`, `dovecot-core`, and `dovecot-imapd`. Configured `main.cf` (`myhostname = enterprise.local`, `home_mailbox = Maildir/`) and `10-mail.conf` (`mail_location = maildir:~/Maildir`), then restarted both services.

---

## 5.0 Testing & Results
- **ICMP & Routing Connectivity:** Verified mutual `ping` reachability across the Private Cloud, Linux Server, Firewall/Gateway, and End-User VM, confirming `default via 192.168.123.200` on client routes.
- **DHCP Service:** Confirmed `DHCPDISCOVER → DHCPOFFER → DHCPREQUEST → DHCPACK` handshakes assigning dynamic leases in `192.168.123.0/24`.
- **Email Service:** Tested SMTP submission via `telnet` on port `25` (`HELO`, `MAIL FROM`, `RCPT TO`, `DATA`) and confirmed local mailbox delivery.
- **Private Cloud Access:** Logged in from the end-user VM browser to Nextcloud using the `userone` account and verified file dashboard access.

## 6.0 Limitations & Lessons Learned
- **Packet Filtering Constraints:** Due to resource limits, virtualized wireless bridging, and lack of dedicated physical router/switch hardware, full inline packet filtering across all VMs was partially constrained during live testing.
- **Lab Documentation Hygiene:** Sensitive lab passwords, personal emails, and local VM identifiers have been sanitized from this public documentation.
