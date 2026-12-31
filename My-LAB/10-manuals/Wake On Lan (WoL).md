```bash
apt update && apt install -y ethtool
ip a
ethtool <interface name>


```

Waking up computer:
```
apt install -y wakeonlan

wakeonlan AA:BB:CC:DD:EE:FF
```
