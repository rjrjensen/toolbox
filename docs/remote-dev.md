# Remote Development

## Wake-on-LAN

Wake a sleeping machine on the local network by sending a magic packet to its
MAC address.

Installed via Brewfile on macOS (`brew "wakeonlan"`).

### Wake by MAC address

```sh
wakeonlan AA:BB:CC:DD:EE:FF
```

### Wake by IP address (if you have a static LAN IP set)

```sh
arp -a | grep "192.168.0.100" | awk '{print $4}' | xargs wakeonlan
```

Replace `192.168.0.100` with the static IP of the machine you want to wake.

### Requirements

- The target machine must have Wake-on-LAN enabled in its BIOS/UEFI
- Both machines must be on the same local network (or you need a directed
  broadcast setup for cross-subnet)
- The target machine needs a static IP or DHCP reservation to make the
  IP-based approach reliable
