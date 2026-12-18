# Cuebond | Enterprise Windows Server & Hybrid Identity Lab

**Windows Server 2025 | VMware Workstation Pro | Active Directory | DNS | DHCP | Group Policy | PowerShell | Microsoft Entra ID**

## Project Overview

Cuebond is a hands-on enterprise IT infrastructure home lab built using VMware Workstation Pro.

The environment simulates a business network using Windows Server 2025 for Active Directory services, Windows Server 2019 as a dedicated file server, and Windows client computers.

I developed this project to gain practical experience in virtualization, Windows Server administration, Active Directory, DNS, DHCP, Group Policy, file sharing, PowerShell automation, and hybrid identity.

- **Domain:** cuebond.local
- **Virtualization:** VMware Workstation Pro
- **Windows Server 2025:** Active Directory and network services
- **Windows Server 2019:** File server
- **Cloud Identity:** Microsoft Entra ID

## Infrastructure Diagram

[View CueBond Lab Infrastructure Diagram](diagrams/CueBond-Lab-Structure.md)

---

## 2. Project Objectives

- Deploy Windows Server 2025 using VMware Workstation Pro.
- Install and configure Active Directory Domain Services (AD DS).
- Create and manage Organizational Units (OUs).
- Create domain users and departmental security groups.
- Configure DNS and DHCP services.
- Join Windows client computers to the domain.
- Implement Group Policy Objects (GPOs).
- Configure shared folders and NTFS permissions.
- Automate Active Directory tasks using PowerShell.
- Explore hybrid identity integration with Microsoft Entra ID.
- Develop practical system administration and troubleshooting skills.

---

## 3. Technologies Used

| Technology | Purpose |
|------------|---------|
| VMware Workstation Pro | Hosting and managing virtual machines |
| Windows Server 2025 | Server administration |
| Windows Server 2019 | File Server |
| Active Directory Domain Services | Domain and identity management |
| DNS | Domain name resolution |
| DHCP | Automatic IP address assignment |
| Group Policy | Centralized security and user configuration |
| Windows File Services | Network file sharing |
| NTFS Permissions | File and folder access management |
| Windows PowerShell | Administrative automation |
| Microsoft Entra ID | Cloud identity management |
| Microsoft Entra Connect | Hybrid identity integration |

---

## 4. Virtualization Environment

The CueBond infrastructure was deployed using VMware Workstation Pro.

The virtualization platform allows multiple operating systems to run in an isolated lab environment.

### Key Activities

- Created and configured virtual machines.
- Installed Windows Server 2025 and Windows Server 2019.
- Configured virtual networking.
- Connected Windows client computers to the domain.
- Managed virtual machines for infrastructure testing.

### Skills Demonstrated

- VMware Workstation Pro
- Virtual Machine Configuration
- Windows Server Virtualization
- Virtual Networking
- Virtual Lab Administration

---

## 5. Active Directory Infrastructure

### Domain Configuration

Deployed Active Directory Domain Services to create the CueBond enterprise domain.

**Domain Name:** `cuebond.local`

The environment uses Organizational Units to organize employees, computers, contractors, administrative accounts, and security groups.

### Organizational Unit Structure

#### Administrative Accounts

**OU: Admin Account**

- Admin_Account
- Service_Account

These OUs separate administrative and service accounts from regular employee accounts.

#### Computer Management

**OU: Cuebond computers**

- Servers
- Workstations

This structure separates server and workstation computer objects for easier administration.

#### Contractor Management

**OU: Cuebond Contractors**

- Canada
- UK
- USA

Contractor accounts are organized by geographical location.

#### Employee Management

**OU: Cuebond Staff**

- Finance
- HR
- IT
- Management

Employee accounts are organized according to their departments.

#### Domain Controllers

**OU: Domain Controllers**

Used to organize domain controller computer accounts.

#### Security Group Management

**OU: Groups**

Created the following security groups:

- Finance Admin
- Finance Users
- HR Admins
- HR Users
- IT Admin
- IT Users
- Managers

These groups support departmental access management.

### Skills Demonstrated

- Active Directory installation and configuration
- Organizational Unit management
- User account administration
- Security group management
- Identity and access management

---

## 6. DNS Configuration

Configured DNS services to support name resolution within the Cuebond domain.

### Tasks Completed

- Configured a DNS forward lookup zone.
- Configured a reverse lookup zone.
- Verified DNS settings on a domain-connected client.
- Tested DNS name resolution.

### Skills Demonstrated

- DNS administration
- Forward and reverse lookup zones
- Client DNS configuration
- Network troubleshooting

---

## 7. DHCP Configuration

Configured DHCP to automatically assign IP addresses and network settings to client computers.

### Tasks Completed

- Created a DHCP scope.
- Configured automatic IP address allocation.
- Reviewed DHCP lease information.
- Verified client IP configuration using `ipconfig`.

### Skills Demonstrated

- DHCP administration
- IP address management
- Network configuration
- Client connectivity troubleshooting

---

## 8. Domain-Joined Client Configuration

Configured a Windows client computer to communicate with the CueBond domain.

### Tasks Completed

- Configured client network settings.
- Joined a Windows client computer to `cuebond.local`.
- Verified DNS connectivity.
- Tested domain user authentication.
- Confirmed domain login.

### Skills Demonstrated

- Windows client administration
- Domain joining
- DNS troubleshooting
- Active Directory authentication

---

## 9. Group Policy Management

Configured Group Policy Objects to centrally manage security settings and user configurations.

### Security Policies

**Password Policy**
- Configured password policy settings.

**Account Lockout Policy**
- Configured account lockout settings.
  
**Windows Firewall Policy**
- Configured Windows Firewall settings through Group Policy.

**Control Panel Restrictions**
- Configured restrictions on Control Panel access for Finance Users.

### Departmental Desktop Policies

Configured desktop wallpaper policies for:

- Finance
- HR
- IT

These policies demonstrate how user settings can be managed based on departmental requirements.

### Network Drive Mapping

Configured Group Policy Preferences to map network drives for users.

### Skills Demonstrated

- Group Policy creation and management
- Security policy configuration
- User environment management
- Department-based policy administration
- Group Policy Preferences

---

## 10. Windows Server 2019 - File Server

Deployed Windows Server 2019 as a dedicated file server to provide centralized file storage and access within the CueBond domain.

### Configurations

- Configured shared folders on the file server.
- Created a shared directory at E:\Shares.
- Configured NTFS and share permissions.
- Assigned Full Control permissions to Administrators and SYSTEM.
- Configured Read & Execute permissions for Users.
- Reviewed permission inheritance and special permissions.
- Configured network drive mapping using Group Policy.

### Skills Demonstrated

- Windows Server 2019 Administration
- File Server Configuration
- NTFS and Share Permissions
- Network File Sharing
- Group Policy Drive Mapping
---

## 11. PowerShell Automation

Developed PowerShell scripts to practice automating common Active Directory administrative tasks.

The scripts use PowerShell concepts such as variables, arrays, hashtables, loops, conditional statements, and a CSV file.

### Bulk User Creation

**Script:** `scripts/ADUserAccountCreation.ps1`

- Imports employee information from CSV.
- Validates employee departments.
- Checks for existing user accounts.
- Creates Active Directory users.
- Assigns users to departmental OUs.
- Populates employee attributes.

### Organizational Unit Creation

**Script:** `scripts/OUCreationScript.ps1`

- Defines departmental OUs.
- Checks whether each OU exists.
- Creates missing OUs.

### Security Group Creation

**Script:** `scripts/SecurityGroupCreation.ps1`

- Defines departmental security groups.
- Checks whether groups exist.
- Creates missing security groups.

### Group Membership Automation

**Script:** `scripts/AddUsersToGroups.ps1`

- Imports employee information from CSV.
- Identifies employee departments.
- Maps departments to security groups.
- Adds users to the appropriate groups.

### Active Directory User Reporting

**Script:** `scripts/ExportADUsers.ps1`

- Retrieves Active Directory user information.
- Selects relevant user attributes.
- Exports user information to CSV.

### Skills Demonstrated

- PowerShell scripting
- CSV-based user provisioning
- Active Directory automation
- Security group management
- Administrative reporting

---

## 12. Hybrid Identity Integration with Microsoft Entra ID

Explored hybrid identity integration between on-premises Active Directory and Microsoft Entra ID.

### Activities

- Worked with Microsoft Entra Connect.
- Configured hybrid identity connectivity.
- Reviewed Microsoft Entra Connect configuration.
- Checked synchronization status.

### Skills Demonstrated

- Hybrid identity concepts
- Microsoft Entra ID administration
- Microsoft Entra Connect configuration
- On-premises and cloud identity integration

---

## 13. Repository Structure

The repository is organized into the following folders:

### scripts

Contains PowerShell scripts for:

- Bulk user creation
- Organizational Unit creation
- Security group creation
- Group membership management
- Active Directory reporting

### data

Contains sample CSV files used for PowerShell automation.

### Infrastructure

Contains screenshots documenting:

- Windows Server roles
- Active Directory OUs
- User accounts
- Security groups
- DNS configuration
- DHCP configuration
- Domain-joined clients
- Group Policy configurations
- Network drive mapping
- NTFS permissions
- Hybrid identity configuration

### diagrams

Contains infrastructure diagrams illustrating the Active Directory environment.

---

## 14. Project Evidence

Screenshots are included to demonstrate the configurations implemented in the Cuebond lab.

### Active Directory

- Server Manager roles
- Organizational Unit structure
- Users organized into departmental OUs
- Departmental security groups

### Network Services

- DNS forward lookup zone
- DNS reverse lookup zone
- DHCP scope
- DHCP leases
- Client IP configuration
- DNS connectivity verification

### Group Policy

- Password policy
- Account lockout policy
- Control Panel restrictions
- Windows Firewall policy
- Finance desktop wallpaper policy
- HR desktop wallpaper policy
- IT desktop wallpaper policy
- Network drive mapping policy

### File Services

- Shared folder permissions
- NTFS permissions

### Hybrid Identity

- Microsoft Entra Connect setup
- Microsoft Entra Connect status

### PowerShell

- Active Directory user creation
- Security group management
- CSV-based automation

---

## 15. Skills Demonstrated
 
This project provided practical experience in:
 
- VMware Workstation Pro
- Virtualization and Virtual Networking
- Windows Server 2025 and 2019 Administration
- Active Directory Domain Services
- Organizational Unit Management
- User Account Administration
- Security Group Management
- Identity and Access Management
- DNS and DHCP Administration
- Windows Client Administration
- Group Policy Management
- NTFS Permissions
- File Sharing and Network Drive Mapping
- PowerShell Automation
- Microsoft Entra Hybrid Identity
- IT Infrastructure Troubleshooting
 
---
 
## 16. Future Improvements
 
Planned improvements include:
 
- Expanding PowerShell learning and automation.
- Implementing additional Group Policy configurations.
- Exploring further Microsoft Azure integration.
- Improving security group-based access control.
- Documenting troubleshooting scenarios.
- Adding more infrastructure diagrams.
- Expanding hybrid identity testing and documentation.
 
---
 
## 17. Author
 
**Chinenye Jennifer Nwachukwu**
 
IT Service Desk Professional
 
**Microsoft Certified: Azure Administrator Associate (AZ-104)**
 
Career Focus:
 
- System Administration
- Cloud Administration
- Cloud Engineering
 
This project forms part of my professional IT portfolio and demonstrates my committment to developing practical infrastructure administration and cloud technology skills.
