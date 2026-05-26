# 🛡️ Azure Network Intrusion Detection & Automated Response

## 📖 Project Overview
This project demonstrates a fully functional, closed-loop Security Orchestration, Automation, and Response (SOAR) architecture deployed entirely within Microsoft Azure. It is designed to expose a vulnerable asset, capture high-fidelity malicious telemetry from live simulated attacks, detect the intrusion using custom SIEM analytics, and automatically isolate the threat at the network level.

## 🎯 Key Outcomes
* Engineered a custom telemetry pipeline combining network flow logs and host-level authentication data.
* Executed live adversary simulations using industry-standard offensive security tools to generate actionable indicators of compromise (IoCs).
* Run custom Kusto Query Language (KQL) detection rules mapped to MITRE ATT&CK tactics, utilizing advanced entity mapping.
* Developed an Azure Logic App playbook to interact directly with the Azure Resource Manager API, dynamically updating Network Security Groups (NSGs) to block attacker IPs with zero human intervention.

## 🛠️ Technology Stack & Tools
* **Cloud Infrastructure:** Azure Virtual Machines (Ubuntu Linux), Virtual Networks (VNet), Network Security Groups (NSG)
* **SIEM & Logging:** Microsoft Sentinel, Log Analytics Workspace, Azure Monitor Agent (AMA), Network Watcher (Traffic Analytics)
* **Automation (SOAR):** Azure Logic Apps, Azure Resource Manager (ARM) API
* **Offensive Tools (Kali Linux):** `Nmap`, `Hydra`, `hping3`
* **Languages & Formats:** Kusto Query Language (KQL), JSON

## ⚙️ Architecture Flow
1. **Target:** An Ubuntu VM is deployed with SSH intentionally exposed to the public internet.
2. **Attack:** A Kali Linux machine runs reconnaissance (Port Scans) and aggressive SSH brute-force attacks against the target.
3. **Telemetry:** Host `syslog` auth failures and network flow anomalies are continuously ingested into Sentinel.
4. **Detection:** A custom scheduled analytic rule queries the `Syslog` table for threshold breaches (e.g., >5 failed logins) and extracts the attacker's IP address.
5. **Response:** Sentinel bundles the alerts into an Incident, firing an Azure Logic App playbook.
6. **Remediation:** The Logic App parses the incident JSON, extracts the malicious IP, and dynamically injects a Priority 100 `Deny` rule into the VM's NSG, severing the attacker's connection.

## 📸 Project Gallery
*(See more screenshots above)*

* **Sentinel Detection:**
  <img width="1364" height="499" alt="kql-query-1" src="https://github.com/user-attachments/assets/89004aaa-ab82-4c46-a6e8-bbf80b3bd347" />

* **Logic App Automation:** 
  <img width="1658" height="824" alt="logic-app-playbook" src="https://github.com/user-attachments/assets/dfad62a4-b42e-4f71-a94b-d3d861c78a40" />

* **Automated Network Isolation:**
  <img width="1631" height="792" alt="nsg-deny-rule-automated" src="https://github.com/user-attachments/assets/c247f754-6ecd-49bc-a421-a75377814f2e" />
