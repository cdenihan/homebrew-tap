# Homebrew tap

Custom Homebrew packages for cdenihan.

## VMware to UTM

Import a powered-off VMware Linux VM into UTM on Apple Silicon with [vmware-to-utm](https://github.com/GreatMillsHighSchool/CyberPatriot-VMware-To-UTM).

```sh
brew install cdenihan/tap/vmware-to-utm
vmware-to-utm doctor
vmware-to-utm inspect ~/Downloads/Mint
vmware-to-utm migrate ~/Downloads/Mint
```

The formula builds with Swift 6 on macOS 14 or later and installs QEMU. Install UTM 5.0.9 or later separately for full imports. New VMs get 8 GiB of memory, four CPU cores and the GPU-accelerated `virtio-vga-gl` display. Use `--convert-only` to convert and verify disks without UTM.

## XFER

Install [XFER](https://github.com/cdenihan/XFER), the direct encrypted file transfer tool:

```sh
brew install cdenihan/tap/xfer
xfer --version
```

The formula selects the matching macOS release binary for Apple Silicon or Intel. Use `brew upgrade xfer` to update it; the built-in `xfer update` command is for standalone installations. The [XFER update workflow](.github/workflows/update-xfer.yml) checks GitHub Releases daily and on manual dispatch, verifies both macOS asset digests, tests the changed formula, and commits it.
