# Incident note: many failed logins

This was a planned test on my own PC, written up as if it were real.

- **What happened:** 10 failed sign-ins in a row for the user `fakeuser`.
- **When it started and ended:** 28 December 2026, 13:55:35 to 13:55:44 UTC.
- **Which computer and account:** `windows-lab`. The account does not exist on it.
- **Where it came from:** the same computer, not the network.
- **How I noticed it:** Wazuh rule 60122 for single failures, then rule 60204, "Multiple Windows Logon Failures", level 10, on the eighth. The dashboard panel **Failed logins** showed 10.
- **Was it successful? How do I know?** No. The account does not exist, so no password could work.
- **What I would do to stop it:** find the program that made the attempts, check who was using the computer, and look for successful logins around the same time.
- **What would have caught it sooner:** a lower limit than 8 failures, at the cost of more false alarms from people who mistype.
