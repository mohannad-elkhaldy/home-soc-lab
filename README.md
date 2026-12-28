# Home SOC lab

A security operations center for your own home: what is on the network, what happens on the computers, and one screen that shows both sides of the story.

| Tool | Question it answers |
| --- | --- |
| [NetAlertX](https://github.com/netalertx/NetAlertX) | Which devices are on my network, and is one of them new? |
| [Wazuh](https://wazuh.com/) (from the Wazuh lab) | What happened on my computers? |
| [Grafana](https://grafana.com/) | What does the last day look like at a glance? |

**Do the [Wazuh lab](https://github.com/Slumpy-Grumpy/wazuh-siem-lab) first.** This lab runs on the same Ubuntu machine and reads its alerts. Give that machine 10 GB of memory. NetAlertX needs Linux and a **Bridged Adapter**; otherwise it only sees VirtualBox's own network.

Only scan a network you own or have permission to scan.

## 1. Start

`./start.sh` prints the two addresses. Grafana's password is in `.env`.

## 2. Close the open door

NetAlertX has **no password** at first. Before anything else, open its settings, turn on **Set password**, and choose your own. The [security guide](https://docs.netalertx.com/SECURITY) explains it.

## 3. Find your devices

1. Run `ip -brief address` on Ubuntu to see your network card and range, such as `enp0s3` and `192.168.1.0/24`.
2. In NetAlertX, set **Networks to scan** to `192.168.1.0/24 --interface=enp0s3`, with your own values.
3. After a few minutes, give each device a name. Anything you cannot name is worth finding out about.
4. Test it: connect a phone that was not on the Wi-Fi and see how long the "new device" alert takes. Many phones use a random address per network, so one phone can look new more than once.

## 4. Look at the dashboard

In Grafana, open **Dashboards > Home SOC**. It shows alerts over time, serious alerts, file changes, failed logins and the ATT&CK techniques seen. Grafana signs in to Wazuh with a user that can only read.

## 5. Run an attack and follow it

Only against your own Ubuntu machine. If it has no SSH server yet: `sudo apt install -y openssh-server`.

1. Install a Wazuh agent on a second Ubuntu machine, or use the Windows laptop from the Wazuh lab.
2. From Kali, scan it: `nmap -sV <its address>`. From another terminal, try to sign in with a wrong password several times.
3. Find the failed logins on the dashboard.
4. Write a short incident note: what happened, when, from where, how you noticed, and what you would do next. `results/incident-template.md` has the headings.

A plain port scan often raises **no** alert in this setup, because Wazuh reads logs and a scan may leave none. That gap is worth writing down. A network sensor such as Suricata would fill it.

## What the video adds

The guide for the video also sends file alerts to Airia, an outside AI service, which writes a summary of each one. That part is left out here: it needs an account and sends your alert data to another company.

## If it does not work

- `network single-node_default not found`: the Wazuh stack is not running. Start it in `~/wazuh-docker/single-node`.
- Grafana says "No data": widen the time range, then test **Connections > Data sources > Wazuh alerts**.
- NetAlertX finds nothing: check the network range, the card name and the Bridged Adapter setting.

## Status

Ready to run, results to come. The setup files were checked piece by piece, but have not yet been run from start to finish on real machines.

Built as a learning project with an AI coding assistant. The idea comes from [a video by The Social Dork](https://www.youtube.com/watch?v=nuYT-fZgAVk).
