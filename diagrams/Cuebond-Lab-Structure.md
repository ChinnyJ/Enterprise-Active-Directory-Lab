# CueBond Enterprise IT Infrastructure

## Lab Architecture

```text
/CueBond-Enterprise-IT-Lab (cuebond.local)
│
├── /VMware-Workstation-Pro
│   ├── /Windows-Server-2025
│   │   ├── Active Directory Domain Services
│   │   ├── DNS Server
│   │   ├── DHCP Server
│   │   ├── Group Policy Management
│   │   └── PowerShell Automation
│   │
│   ├── /Windows-Server-2019
│   │   ├── File Server
│   │   ├── Shared Folders
│   │   ├── NTFS Permissions
│   │   └── Network Drive Mapping
│   │
│   └── /Windows-Client-PC
│       ├── Domain Joined (cuebond.local)
│       ├── DHCP Client
│       └── Group Policy Application
│
└── /Microsoft-Entra-ID
    └── Microsoft Entra Connect (Hybrid Identity Setup)
```
