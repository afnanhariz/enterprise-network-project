# CSCI 4331: Enterprise Network & Private Cloud Lab

A team academic infrastructure project for **CSCI 4331 – Enterprise Network** (Semester 2 2024/2025, Kulliyyah of Information and Communication Technology, IIUM), focused on building and documenting a multi-node virtualized enterprise network integrating a private cloud, firewall rules, and Linux network services (DHCP and email).

## Network Architecture & Components
* **Private Cloud (Nextcloud + MariaDB via Docker):** Deployed on an Ubuntu virtual machine using Docker and Docker Compose, configured with trusted IP domains and user account/quota management (`admin` and standard user accounts).
* **Firewall & Routing Gateway (UFW):** Configured Uncomplicated Firewall (`ufw`) on a virtual machine acting as a gateway/router (`192.168.123.200/24`), allowing required administrative/web traffic (`SSH/22`, `HTTP/80`, `HTTPS/443`) and defining port/IP filtering policies.
* **Linux Server — DHCP & Email Services:** Configured an Ubuntu Server VM with `isc-dhcp-server` (serving IP leases on the `192.168.123.0/24` subnet) alongside **Postfix** and **Dovecot** (`enterprise.local` / `Maildir`) for local mail delivery testing.
* **Client / End-User Host:** Tested network reachability (`ping`, `ip route`), DHCP lease acquisition (`dhclient`), SMTP/IMAP mail flow, and Nextcloud web access from a client VM.

## Key Takeaways & Challenges Documented
* **End-to-End Service Integration:** Verified IP connectivity, routing, dynamic IP assignment, mail delivery, and private cloud access across interconnected virtual machines.
* **Real-World Troubleshooting & Constraints:** Documented practical constraints encountered during lab testing—including repository/network reachability issues during package updates, full packet-filtering limitations in a constrained VM/wireless lab setup, and coordinating multi-VM setups across team members.

## Team & Course Context
* **Course:** CSCI 4331 – Enterprise Network (Semester 2, 2024/2025), IIUM
* **Group Members:** Abdullah Alwafi Bin Mohd Aminudin, Aiman Kamil Bin Zainuddin, Muhammad Afnan Hariz Bin Abdul Kahar, Muhammad Uzair Bin Mohammad Zakir, Eimran Hakeem Bin Uda Iskandar, Umar Bin Fauzan, Ahmad Fahmi Bin Mohd Zaki
* **Lecturer:** Dr. Zainab Senan Mahmod Attar Bashi

> **Note:** Sensitive credentials, live keys, and heavy virtual machine disk images are excluded from this repository.
