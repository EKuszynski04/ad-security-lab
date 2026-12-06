
# PowerShell Scripts README

This README is used to document all the PowerShell scripts used to automate the building and configuration of the `school.local` Active Directory environment. It will also highlight prerequisites needed before the PowerShell scripts can be run successfully.

All the scripts listed below were performed in order. All these scripts are to be run on the Domain Controller machine.

##  Script Index

| Order | Script | Purpose |
| :--- | :--- | :--- |
| 01 | [  **`create-ous.ps1`**](https://github.com/EKuszynski04/ad-security-lab/config/ad/create-ous.ps1) | Create AD OUs. |
| 02 | [**`create-students.ps1`**](https://github.com/EKuszynski04/ad-security-lab/config/ad/create-students.ps1) | Generate student accounts. |
| 03 | [**`create-teachers.ps1`**](https://github.com/EKuszynski04/ad-security-lab/config/ad/create-teachers.ps1) | Generate teacher accounts. |
| 04 | [**`create-IT-admin-contractor-staff-ous.ps1`**](https://github.com/EKuszynski04/ad-security-lab/config/ad/create-IT-admin-contractor-staff-ous.ps1) | Generate staff and contractor accounts. |
| 05 | [**`create-security-groups.ps1`**](https://github.com/EKuszynski04/ad-security-lab/config/ad/create-security-groups.ps1) | Create groups and assign members. |
| 06 | [**`set-file-permissions.ps1`**](https://github.com/EKuszynski04/ad-security-lab/config/ad/set-file-permissions.ps1) | Configure file permissions. |
| 07 | [**`remote-share-permissions.ps1`**](https://github.com/EKuszynski04/ad-security-lab/config/ad/remote-share-permissions.ps1) | Configure share permissions. |
| 08 | [**`setup-LAPS-permissions.ps1`**](https://github.com/EKuszynski04/ad-security-lab/config/ad/setup-LAPS-permissions.ps1) | Configure LAPS permissions. |
| 09 | [**`set-auditing-rules.ps1`**](https://github.com/EKuszynski04/ad-security-lab/config/ad/set-auditing-rules.ps1) | Configure auditing rules for AD objects. |

## OU and User Creation

*  [ **`create-ous.ps1`**](https://github.com/EKuszynski04/ad-security-lab/config/ad/create-ous.ps1) – Creates the custom OU structure separating objects by type and role.
*   [**`create-computer-ous.ps1`**](https://github.com/EKuszynski04/ad-security-lab/config/ad/create-computer-ous.ps1) – Creates the School Computers sub-OU. *(Note: This script doesn't work if implemented in the original order and was used to accommodate the original `create-ous.ps1` script. The School Computers OU was originally named "Computers", which conflicted with the default Computers OU, so this script was used to fix that).*
*   [**`create-students.ps1`**](https://github.com/EKuszynski04/ad-security-lab/config/ad/create-students.ps1) – Generates 1,200 student accounts by randomising first and last names, as well as separating them by year group before adding them to specific sub-OUs.
*   [**`create-teachers.ps1`**](https://github.com/EKuszynski04/ad-security-lab/config/ad/create-teachers.ps1) – Generates 110 teacher accounts by randomising first and last names, then adding them to the Teacher sub-OU.
*   [**`create-IT-admin-contractor-staff-ous.ps1`**](https://github.com/EKuszynski04/ad-security-lab/config/ad/create-IT-admin-contractor-staff-ous.ps1) – Generates the Admin, Contractor, and Staff accounts. Ensures Admin accounts have dual accounts and that Contractors have expiry dates for their accounts.

##  Security Configuration

*   [**`create-security-groups.ps1`**](https://github.com/EKuszynski04/ad-security-lab/config/ad/create-security-groups.ps1) – Creates security groups and assigns then adds the relevant users such as IT staff and teachers to the groups.

> **Prerequisite:** Requires the File Server.

*   [**`set-file-permissions.ps1`**](https://github.com/EKuszynski04/ad-security-lab/config/ad/set-file-permissions.ps1) – Removes existing permissions whilst granting permissions to the security groups for access to file permissions.

> **Prerequisite:** Requires the File Server.

*   [**`remote-share-permissions.ps1`**](https://github.com/EKuszynski04/ad-security-lab/config/ad/remote-share-permissions.ps1) – Sets the share permissions on the File Server so that only relevant users have access.

> **Prerequisite:** Requires LAPS and the File Server.

*   [**`setup-LAPS-permissions.ps1`**](https://github.com/EKuszynski04/ad-security-lab/config/ad/setup-LAPS-permissions.ps1) – Extends the schema and updates permissions so only relevant parties can view the password.

> **Prerequisite:** Requires the File Server.

*   [**`set-auditing-rules.ps1`**](https://github.com/EKuszynski04/ad-security-lab/config/ad/set-auditing-rules.ps1) – Enables auditing on the file system locally on the File Server whilst also adding auditing rules for file folders.

---

## Prerequisites

1.  **Run as Administrator:** All scripts must be run locally with elevated permissions on the Domain Controller.
2.  **File Server:** A File Server has to have joined the domain with a `C:\Files` directory containing the `StaffData`, `StudentData` and `ExamPapers` sub-directories.
3.  **LAPS:** Legacy LAPS was used in this environment.
4.  **Workstation:** Must be joined to the domain and have had LAPS enabled and set up.