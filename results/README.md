# Result

28 December 2026. NetAlertX 26.12.0 and Grafana 13.4.1 ran in Docker on the Kali machine from the [Wazuh lab](https://github.com/Slumpy-Grumpy/wazuh-siem-lab), next to the Wazuh server. The machine had 4 processor cores and 8 GB of memory.

## Dashboard

Grafana read the alerts from the two tests in the [Wazuh results](https://github.com/Slumpy-Grumpy/wazuh-siem-lab/blob/main/results/README.md).

| Panel | Expected | Shown |
| --- | --- | --- |
| File changes | 16 | 16 |
| Failed logins | 10 | 9 at first, 10 after a fix |
| Serious alerts (level 10 and up) | 3 | 3 |

![Grafana dashboard with alert counts, a timeline and the changed files](dashboard.png)

**The bug:** Wazuh puts single failures in the group `authentication_failed`, but the alert for many failures in `authentication_failures`. The panel only counted the first, so it missed the most serious one. It now counts both.

Most of the 709 alerts are not attacks. Many are checks of how the computers are set up.

## Devices

NetAlertX found 6 entries: the Windows PC, the Kali machine, three addresses that belong to VirtualBox, and one for the internet connection.

![NetAlertX counters: 6 devices, 6 connected, 6 new](devices.png)

**The first scan was very slow.** NetAlertX had added Docker's own network by itself, with 65,536 addresses. After removing it from **Networks to scan**, the devices appeared within two minutes.

The device list is not shown, because it includes the public address of the internet connection. Check for that before you share a screenshot of it.

An example incident note for the failed logins is in [incident-failed-logins.md](incident-failed-logins.md).

## What was not tested

- The home Wi-Fi was not scanned. The machine was on VirtualBox's private networks, so phones and other devices could not appear.
- The "new device" alert, the SSH attack in step 5 and the lower dashboard panels were not checked.
- The table of common alerts can be slightly off. It showed 8 for an alert that was raised 9 times.

The lab was built and tested with the help of an AI assistant.
