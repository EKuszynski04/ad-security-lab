
# Build vs Design

**Date:** 6/12/26

The original design established the intended architecture for the environment. During implementation, certain decisions and changes had to be made to accommodate certain limitations.

The purpose of this document is to highlight all the discrepancies between the current build and design, providing explanations and reasoning for any differences. Further changes and decisions will be implemented during the Detection Engineering phase.

##  Current Implementation Status

| Area | Implementation Status | Future Action |
| :--- | :--- | :--- |
| Domain model | Complete | N/A |
| OU structure | Complete | N/A |
| Admin tiering | Implemented | Review tier boundaries |
| Delegation | Complete | N/A |
| Account Types | Complete | N/A |
| GPO strategy | Implemented | Review policy configuration |
| LAPS | Complete | N/A |
| SIEM | Core deployment complete | Expand log sources |


## Domain Model

**Original Design:** Single Domain  
**Implementation:** Single Domain (`school.local`)

**Evaluation:**  
The original design proposed a single domain environment due to a single-site location as well as a single administrator maintaining the environment. The design was successfully implemented without any issues. The decision to use the single domain proved to be appropriate for the scale of the environment without unnecessary complications.

## OU Structure

**Original Design:** Hybrid Structure  
**Implementation:** Hybrid Structure (Computers OU renamed)

**Difference:**  
The original structure was maintained; however, a naming conflict resulted in an additional script being required to correct the computer OU structure.

**Evaluation:**  
During implementation, a naming conflict between the Active Directory Computer container presented itself. The initial design had the school computers OU named just "Computers", which resulted in the OU creation script failing. To resolve this issue, an additional `create-computer-ous.ps1` script was used to create the intended structure. The original `create-ous.ps1` script was also adjusted to accommodate the change of the computers OU name to "School Computers" instead. The fundamental structure, however, did not change.

## Admin Tiering

**Original Design:** Tiered Administrative Model  
**Implementation:** Tiered Administrative Model

**Evaluation:**  
The Tier 0 Domain Controller was hardened using a GPO that prevented standard users from logging in locally. Tier 1 and 2 were hardened by only allowing the IT admins security group local administrative rights to the workstation whilst Domain Admins were blocked from accessing Tier 2 machines.


## Delegation

**Original Design:** Role-Based Delegation  
**Implementation:** Role-Based Delegation

**Difference:**  
Role-based restrictions were replaced by focusing on role-based permissions.

**Evaluation:**  
Role-based delegation was successfully implemented through the use of security groups mapped directly to the file server permissions. IT admins have local administrative rights exclusively whilst HR staff have exclusive access to staff data. The decision to focus more on modifying permissions instead of applying restrictions came due to the underlying requirements of monitoring file access and resulted in a more seamless application of access control.


## Account Types

**Original Design:** Separation of Accounts  
**Implementation:** Separation of Accounts

**Evaluation:**  
IT staff were given two types of accounts: a standard account and a privileged admin account. This directly mirrors the original design and proved to be the correct decision as it helped harden security.


## GPO Strategy

**Original Design:** Hierarchical GPO Application  
**Implementation:** Hierarchical GPO Application

**Difference:**  
The enforced GPO was not included initially as when implementing the GPOs, a misconfiguration to the baseline domain resulted in the admin account on the domain controller being locked out and the virtual machine having to be restored to an earlier state. After this, the Tier 0 group policy was deployed.

**Evaluation:**  
The GPO strategy of a hierarchical structure proved to be appropriate. Having a baseline domain that encompasses the entire domain resulted in all the relevant policies applying to all users and machines, with specific policies such as log on and off locally only applying to the admin accounts. The Tier 0 restriction GPO was linked to the Domain Controllers OU ensuring only Administrators and Domain Admins could log into the DC.

## LAPS

**Original Design:** Windows LAPS  
**Implementation:** Windows Legacy LAPS

**Difference:**  
The original design proposed the use of Windows LAPS; however, the budget constraint of using the free Windows Server licence meant that the free Windows Server evaluation software was implemented, which did not come with Windows LAPS natively. This meant LAPS had to be installed manually, where legacy LAPS proved to be the easiest to implement.

**Evaluation:**  
Using Windows legacy LAPS provided extra security to the workstation machines resulting in rotation passwords being implemented. However, in the future, upgrading to the latest server build with LAPS natively is recommended.

## SIEM Implementation

**Original Design:** Wazuh  
**Implementation:** Wazuh (without certain log sources)

**Difference:**  
The implementation didn’t use Application, PowerShell, and Windows Defender log sources.

**Evaluation:**  
Wazuh was deployed on all Windows devices resulting in a healthy alert flow across all three agents. The SIEM logs various events such as log on and off as well as deeper system processes such as Event ID 1. Further log sources are going to be implemented in the Detection Engineering phase.