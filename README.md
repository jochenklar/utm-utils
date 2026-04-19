utm-utils
=========

Create `cloud-init.iso` from `cloud-init` directory in this repo (see `Makefile` for details):

```bash
make
```

Get cloud image from:

* Debian: https://cloud.debian.org/images/cloud/
  * 13: https://cloud.debian.org/images/cloud/trixie/latest/debian-13-generic-arm64.qcow2
  * 12: https://cloud.debian.org/images/cloud/bookworm/latest/debian-12-generic-arm64.qcow2
  * 11: https://cloud.debian.org/images/cloud/bullseye/latest/debian-11-generic-arm64.qcow2
* Ubuntu: https://cloud-images.ubuntu.com/
  * 24.04: https://cloud-images.ubuntu.com/noble/current/noble-server-cloudimg-arm64.img
  * 22.04: https://cloud-images.ubuntu.com/jammy/current/jammy-server-cloudimg-arm64.img

and download to, e.g., `~/data/iso/debian-13-generic-arm64.qcow2`.

Resize the downloaded image to the choosen size, e.g.:

```
qemu-img resize ~/data/iso/debian-13-generic-arm64.qcow2 20G
```

In [UTM](https://mac.getutm.app/):

* Create a new virtual machine
  1. Select Virtualize
  2. Select Linux
  3. Select hardware as needed
  4. Import existing drive → Select cloud image
  5. Shared directory as needed
  6. Summary → Save
* Edit the new VM → Drives → New → Import ... → Select `cloud-init.iso`.
* Start the VM

`openssl passwd -6` can be used to hash a password.

`arp -a` can be used to check for the IP of a new VM.
