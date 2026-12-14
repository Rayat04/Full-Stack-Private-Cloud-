# Full-Stack Private Cloud Implementation

![Nextcloud](https://img.shields.io/badge/Nextcloud-Hub-0082C9?style=for-the-badge&logo=nextcloud&logoColor=white)
![Rocky Linux](https://img.shields.io/badge/Rocky_Linux-9.6-10B981?style=for-the-badge&logo=rockylinux&logoColor=white)
![Apache](https://img.shields.io/badge/Apache-HTTP_Server-D22128?style=for-the-badge&logo=apache&logoColor=white)
![MariaDB](https://img.shields.io/badge/MariaDB-Database-003545?style=for-the-badge&logo=mariadb&logoColor=white)
![PHP](https://img.shields.io/badge/PHP-8.2-777BB4?style=for-the-badge&logo=php&logoColor=white)
![Docker](https://img.shields.io/badge/Docker-Compose-2496ED?style=for-the-badge&logo=docker&logoColor=white)
![License: MIT](https://img.shields.io/badge/License-MIT-green?style=for-the-badge)

A self-hosted **Full-Stack Private Cloud** built with **Nextcloud Hub** on a **LAMP stack** (Rocky Linux 9.6, Apache HTTP Server, MariaDB, and PHP 8.2). Designed for complete data ownership, secure file storage, and cross-platform access across Windows and Android devices—with both a **1-command Docker Compose setup** and an **automated Rocky Linux VM provisioning script**.

---

## System Architecture

```mermaid
flowchart LR
    WIN["Windows Browser<br/>Web Client"] -->|"HTTP / HTTPS<br/>Bridged LAN"| APACHE
    AND["Android Device<br/>Mobile Client"] -->|"HTTP / HTTPS<br/>Bridged LAN"| APACHE

    subgraph VM["Private Cloud Host (Rocky Linux 9.6 VM / Docker)"]
        APACHE["Apache HTTP Server<br/>+ Firewalld"] --> PHP["PHP 8.2 Runtime<br/>& Extensions"]
        PHP --> NC["Nextcloud Hub<br/>Web UI & File Sync"]
        NC --> DB[("MariaDB<br/>Metadata & Users")]
    end
```

---

## Quick Start (Run Anytime)

### Option A: 1-Command Local Launch (Docker Compose)
Run the full Nextcloud + MariaDB stack on any machine with Docker installed:

```bash
git clone https://github.com/Rayat04/Full-Stack-Private-Cloud-.git
cd Full-Stack-Private-Cloud-
cp .env.example .env   # optional: customize DB passwords & port
docker compose up -d
```
Then open **http://localhost:8080** in your browser to create your admin account. To stop it later, run `docker compose down`.

### Option B: Automated Rocky Linux 9 VM Setup
If you want to replicate the original Oracle VirtualBox + Rocky Linux 9.6 LAMP deployment, run the provisioning script as root on a fresh Rocky Linux 9 VM (with Bridged Networking enabled):

```bash
git clone https://github.com/Rayat04/Full-Stack-Private-Cloud-.git
cd Full-Stack-Private-Cloud-
chmod +x scripts/setup-rocky-linux.sh
sudo ./scripts/setup-rocky-linux.sh
```

---

## Repository Structure

```text
.
├── docker-compose.yml            # 1-command Nextcloud + MariaDB stack
├── .env.example                  # Environment template for Docker Compose
├── scripts/
│   └── setup-rocky-linux.sh      # Automated Rocky Linux 9 LAMP + Nextcloud installer
├── Screenshots/                  # Implementation & verification screenshots
├── Presentation/
│   └── Project Presentation.pptx # Project slide deck
├── Report/
│   └── Project Report.pdf        # Complete academic project report
├── LICENSE                       # MIT License
└── README.md
```

---

## Implementation Highlights
1. **Virtualization & Networking:** Provisioned Rocky Linux 9.6 in Oracle VirtualBox using a **Bridged Network Adapter** for direct LAN access from external devices.
2. **LAMP Stack Configuration:** Configured Apache HTTP Server (`httpd`), MariaDB (dedicated database and least-privilege user), and PHP 8.2 with required Nextcloud extensions.
3. **Firewall & Permissions:** Configured `firewalld` for HTTP/HTTPS traffic and applied strict `apache:apache` ownership on the Nextcloud web root and data directory.
4. **Cross-Platform Validation:** Verified file upload/download and web access from both Windows and Android devices.

---

## Project Screenshots

### Infrastructure & Services
| VirtualBox VM Running | Rocky Linux Bridged IP |
|---|---|
| ![VirtualBox Running](Screenshots/Virtual%20Box%20Running.png) | ![Rocky Linux IP](Screenshots/Rocky%20Linux%20IP%20Address.png) |

| Apache Service Active | Nextcloud Setup Page |
|---|---|
| ![Apache Service](Screenshots/Apache%20Service%20Runnin.png) | ![Nextcloud Setup](Screenshots/Nextcloud%20Setup%20Page.png) |

### Nextcloud Hub & Cross-Platform Access
| Nextcloud Dashboard | File Upload Verification |
|---|---|
| ![Nextcloud Dashboard](Screenshots/Nextcloud%20Dashboard%20.png) | ![File Upload](Screenshots/File%20Upload%20Proof.png) |

| Windows Browser Access |
|---|
| ![Windows Browser](Screenshots/Windows%20Browser.png) |

---

## Documentation
- [Project Report (PDF)](Report/Project%20Report.pdf) — Full implementation details, architecture, and testing results.
- [Project Presentation (PPTX)](Presentation/Project%20Presentation.pptx) — Summary slide deck.

---

**Anush Rayat** · Individual Academic Project · [MIT License](LICENSE)
