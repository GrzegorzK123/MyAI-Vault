**Purpose:** Reset the `root` password on a Proxmox VE host without reinstalling the system.
## Procedure
1. Reboot the Proxmox host.    
2. In the GRUB menu, select the first entry:  
    `Proxmox Virtual Environment`.    
3. Press `e` to edit the boot entry.    
4. Locate the line starting with `linux /boot/vmlinuz-...`.    
5. Append the following parameter at the end of the line:    
    ```bash
    init=/bin/bash
    ```
6. Boot the system by pressing `Ctrl + X`.    
7. Once the root shell is available, execute:
    ```bash
    mount -o remount,rw /
    passwd root
    sync
    reboot -f
    ```
8. Enter and confirm the new root password.
## Notes
- This procedure resets the `root@pam` account password on the Proxmox host.    
- No reinstallation or modification of VM/LXC configurations is required.    
- The GRUB parameter change applies only to the current boot.    
- Physical or remote console access to the host is required.    
- In production environments, consider Secure Boot and disk encryption restrictions.