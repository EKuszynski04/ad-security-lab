# Windows AD Security Lab

A lab project demonstrating the design, implementation and defence of a Windows Active Directory environment. This lab simulates a realworld scenario and uses attack simulations to validate security. Goal of this project is to deepen my understanding of Windows Active Directory by using a hands on lab to simulate real AD use.

## ⚠️ Project Status ⚠️

> This project is currently in the Detection Engineering phase.
- [x] **Phase 1: Scenario & Design** *(Complete)*
- [x] **Phase 2: Lab Build** *(Complete)*
- [x] **Phase 3: SIEM Deployment** (Wazuh) *(In Review)*
- [ ] **Phase 4: Detection Engineering** *(In Progress)*
- [ ] **Phase 5: Attack Simulation** 

## 📌 Project Overview 📌

**The Scenario:** A school with 1200 students and 150 staff requires a new security infrastructure. The environment requires strict control over access to sensitive data and requires full audit logging to satisfy legal and safeguarding requirements.

**The Goal:** Deepen my understanding of Windows Active Directory by designing a secure and appropriate architecture for the scenario. Deploying and using SIEM to capture Windows event logs. Simulating a cyberattack to prove environment can detect and neutralise malicious activity.

## 🏗️ Architecture and Design 🏗️

The environment is designed using a **Hybrid OU Structure**.

![AD OU Structure](docs/visuals/design-decisions-visuals/light-ou-struct.jpg)

*For a deeper dive into the architecture and design read [AD Design Decisions Document](docs/Scenario-Design/design-decisions/AD%20Design%20Decisions%20Document.pdf)*

## 📚 Project Documentation 📚

I have documented the entire lifecycle and every step of this project. All the details as well as the thought processes behind every design decision can be found here:

*   📄 [**Project Scenario**](docs/Scenario-Design/scenario/Windows%20AD%20Project%20Scenario.pdf) - The problem, scope and success criteria.
*   📄 [**Active Directory Design Decisions**](docs/Scenario-Design/design-decisions/AD%20Design%20Decisions%20Document.pdf) - Each decision for the Domain Model, OU Structure, Admin Tiering, LAPS and GPO strategy design.
*   📄 [**SIEM Design**](docs/Scenario-Design/SIEM-design/SIEM%20Design%20Document.pdf) - The logging strategy, retention policy and alerting philosophy for Wazuh.
*   📄 [**PowerShell Scripts**](docs/environment/PowerShell/PowerShell%20Scripts.pdf) - A document highlighting each PowerShell scripts used as well as their purposes.
*   📄 [**Build vs Design**](docs/environment/Build%20vs%20Design.pdf) - A intermediate document used to comapre current implementation vs design.


## 🚀 Project Management 🚀

This project has a 12-week real life time deadline of 23/01/2027. Jira is used for all the tracking of the development lifecycle. Each stage of development has its own phase.

![Jira Progression](screenshots/jira/JIRA%20screenshots%20gif%206-12-26.gif)

## 📸 Screenshots 📸

All the screenshots taken of the environment so far.

[View Active Directory and Users Screenshots](https://github.com/EKuszynski04/ad-security-lab/tree/main/screenshots/Active%20Directory%20and%20Users%20Screenshots)

![Active Directory and Users and Computers Screenshot teaser](screenshots/Active%20Directory%20and%20Users%20Screenshots/ADUC%20OU%20Structure.png)

[View File Server Screenshots](https://github.com/EKuszynski04/ad-security-lab/tree/main/screenshots/File%20Server%20Screenshots)

![File Server Screenshot teaser](screenshots/File%20Server%20Screenshots/File%20server%20file%20directory.png)

[View Group Policy Screenshots](https://github.com/EKuszynski04/ad-security-lab/tree/main/screenshots/Group%20%20Policy%20Screenshots)

![Group Policy Screenshot teaser](screenshots/Group%20%20Policy%20Screenshots/File%20Auditing%20on%20Baseline%20Policy.png)

[View SIEM Screenshots](https://github.com/EKuszynski04/ad-security-lab/tree/main/screenshots/SIEM%20screenshots)

![SIEM Screenshot teaser](screenshots/SIEM%20screenshots/2026-11-23%20All%20agents%20active.png)

[View JIRA Screenshots](https://github.com/EKuszynski04/ad-security-lab/tree/main/screenshots/jira)


## 🛠️ Technology Stack 🛠️

*   **Virtualisation:** VirtualBox
*   **Identity and Access:** Windows Server
*   **SIEM / Monitoring:** Wazuh

## ⚠️ Disclaimer ⚠️

This project is strictly for educational and portfolio purposes. Attacks were carried out in closed and isolated virtual environments.