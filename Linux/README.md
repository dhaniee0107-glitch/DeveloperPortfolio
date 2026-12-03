# Linux workstation evidence

The [system profile](system_profile.md) describes an Ubuntu WSL 2 workstation and shows both manual binary conversions. To inspect the same measurements:

```bash
lscpu
free -h
lsblk -o NAME,SIZE,TYPE,MOUNTPOINT
uname -a
cat /etc/os-release
```

WSL reports the virtual root disk. The physical SSD model and capacity in the table came from the Windows host. The [command transcript](commands_output.txt) records the home directory, first ten process-list lines, mounted filesystems and memory snapshot.
