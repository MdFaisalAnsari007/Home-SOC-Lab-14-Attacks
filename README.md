# SOC Analyst Portfolio – 14 MITRE ATT&CK Simulations

Author: Md Faisal Ansari  
Lab Environment: Kali Linux (Attacker) + Windows 10 (Victim) with Sysmon + Splunk Enterprise

This repository contains a complete end-to-end Home SOC Lab project. I simulated 14 controlled MITRE ATT&CK techniques and performed full professional investigations for each, including:

- Attack Simulation Record
- Evidence Collection Sheet
- Splunk Investigation Worksheet
- SOC Event Timeline
- Security Incident Investigation Report
- Supporting screenshots and telemetry

---

## Lab Architecture

- **Attacker:** Kali Linux
- **Victim / SIEM:** Windows 10 + Sysmon + Splunk Enterprise
- Full investigation pipeline followed for every technique

---

## Attacks Simulated

| # | Attack | MITRE Technique | Folder |
|---|--------|------------------|--------|
| 01 | Network Reconnaissance | T1046 | Attack-01-Network-Reconnaissance |
| 02 | Brute-Force Login | T1110 | Attack-02-Brute-Force |
| 03 | Suspicious PowerShell Execution | T1059.001 | Attack-03-Suspicious-Powershell-execution |
| 04 | Malicious Script Execution | T1059 | Attack-04-Malicious-script-execution |
| 05 | User Account Creation & Privilege Escalation | T1136.001 | Attack-05-User Account Creation & Privilege |
| 06 | Registry Modification | T1112 | Attack-06-Registry-Modification |
| 07 | Scheduled Task Persistence | T1053.005 | Attack-07-Scheduled-task-persistence |
| 08 | Windows Firewall Modification | T1562.004 | Attack-08 – Windows-Firewall-Modification |
| 09 | Suspicious Network Connections | T1071 | Attack-09 — Suspicious Network Connections |
| 10 | File Creation and Modification | T1105 | Attack-10 – File-Creation-and-Modification |
| 11 | Base64 Encoded PowerShell | T1027 | Attack 11 – Base64-Encoded PowerShell |
| 12 | Data Collection and Archiving | T1560.001 | Attack 12 – Data Collection and Archiving |
| 13 | Security Log Clearing Attempt | T1070.001 | Attack-13-Security-Log-Clearing |
| 14 | RDP Remote Access Investigation | T1021.001 | Attack-14-RDP-Remote-Access |

---

## Folder Structure (same for every attack)

Attack-XX-Name/

├── 01-Attack-Simulation/

├── 02-Evidence-Collection/

├── 03-Splunk-Investigation/

├── 04-Event-Timeline/

├── 05-Incident-Report/

└── 06-Screenshots/



---

## Skills Demonstrated

- Sysmon (Events 1, 3, 11, 12, 13)
- PowerShell Script Block Logging (Event 4104)
- Windows Security Logs
- Splunk searching, correlation & timeline building
- MITRE ATT&CK mapping
- Professional SOC documentation & chain-of-custody style evidence handling

---

Note: All simulations used benign/test data only. No real malicious payloads or credentials were used.
