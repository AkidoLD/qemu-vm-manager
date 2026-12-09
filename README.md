# Qemu VM Manager
A CLI tool for managing **qemu** virtual machines entirely written in **bash**.

# What does it allow you to do?
**Qemu Vm Manager** allow it user to easily control his _qemu virtual machines_.
It can :
- Create a virtual disk (.qcow2 or other supported format by qemu)
- Create a new qemu virtual machine
- Show your virtual machine list and status (is running, the OS it uses, the **used / allocated** resources ratio)
- Easy change the configurations of your vms (like change his name, his **RAM**, ..., many parameters)
- Cleanly delete your virtual machine

# How to install ?
This software require **[qemu](https://www.qemu.org/)** installed on your computer. For install it, use the command below or go to [qemu installation page](https://www.qemu.org/download/) for more details:
- **Arch**: `pacman -S qemu`

- **Debian/Ubuntu**:
  - For full system emulation: `apt-get install qemu-system`
  - For emulating Linux binaries: `apt-get install qemu-user-static`

- **Fedora**: `dnf install @virtualization`

- **Gentoo**: `emerge --ask app-emulation/qemu`

- **RHEL/CentOS**: `yum install qemu-kvm`

- **SUSE**: `zypper install qemu`

After that, install the tool on your machine with:
```bash
chmox -x install.sh
./install.sh
```
Your can now use the command `qemu-vm-mng [OPTION, ...] ACTION [OPTION, ...]`.
Use `qemu-vm-mng -h` for more details about the usage.
