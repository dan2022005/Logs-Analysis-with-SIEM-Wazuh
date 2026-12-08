# Lab Environment and Reproduction

The original lab uses Ubuntu Server and Ubuntu Client 24.04 LTS, Kali Linux 2024.4, Windows 11 Home and VMware Workstation. See the README for the observed resource allocation.

## Reproduction checklist (proposed)

1. Use an isolated, authorized virtual network. Avoid connecting a malware analysis lab to production or the public Internet.
2. Install Wazuh central components and enroll the endpoint following official version-matched documentation.
3. Configure collection of SSH authentication and Suricata EVE JSON logs. Verify benign events first.
4. Configure FIM and YARA integration with harmless test files. Verify that scan results are collected centrally.
5. Validate dashboard visibility and retain sanitized evidence.

The original report mentions 1514/UDP; confirm the actual configured transport instead of assuming it is the default. Exact installed versions, custom rule files and original scripts have not been supplied in this package. This checklist is not a turnkey installer.

Related deployment project: [SIEM-WAZUH](https://github.com/dan2022005/SIEM-WAZUH).
