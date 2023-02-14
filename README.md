# meta-dw-prebuilts
Example layers needed to build multiple VM configurations with yocto.

## Setup
Once you have initialized repo with the manifest, run the `addlayers.py` script to include these VM layers in a build.


## Structure
```
dw-vms
├── meta-common
│   ├── conf
│   │   └── layer.conf
│   └── recipes-*
├── meta-vm-default
│   ├── conf
│   │   ├── multiconfig
│   │   │   ├── vm-default.conf
│   │   └── layer.conf
│   └── recipes-*
├── meta-vm-docker
│   ├── conf
│   │   ├── multiconfig
│   │   │   ├── vm-docker.conf
│   │   └── layer.conf
│   └── recipes-*
└── README.md
```
This repository contains multiple layers, each used to build a VM with different features. The top-level directory also contains this README along with useful scripts.

## Multiconfig

Yocto provides support for multiple configuration builds, or building multiple targets with different config settings (such as different architectures). As of Yocto 3.2, this functionality has been extended to allow for different sets of files between different configurations. Since the shared state cache is shared between configurations, this makes it possible to efficiently build VM images with similar features.

### BBMASK and multiconfig

This project uses the `BBMASK` variable to create VMs with separate features. Each VM has its own `meta-vm*` layer, along with a config file in the `conf/multiconfig` directory. The config file chooses a build directory and sets `BBMASK` to exclude all other VM layers. This effectively ensures that only one VM layer is used to build an image.

To make it easier to create a new VM, `confgen.py` is included. This script scans for `meta-vm*` layers and generates a config file for each VM.

## Recipes

Each layer includes some example recipes to demonstrate the capabilities of multiconfig.

* recipes-core/init-ifupdown: Different versions of the interfaces file.
* recipes-core/images: Custom VM images, used to keep track of different packages for different VMs.
* recipes-kernel/linux: Different kernel features (in this example, ethernet and CAN drivers).

## Building
```sh
# Currently this step is needed because github doesn't seem to support git protocol anymore and a bunch of recipes try to use it
git config --global url."https://github.com/".insteadOf git://github.com/

source setupsdk
bitbake-layers add-layer ../sources/meta-avnet
cd ../sources/dw-vms
python addlayers.py
# Build images for the zcu102
MACHINE=zcu102-zynqmp bitbake mc:vm-default:image mc:vm-docker:image
# Build images for the ultra96
MACHINE=u96v2-sbc bitbake mc:vm-default:image mc:vm-docker:image
```