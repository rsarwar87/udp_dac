# Mars AX3 PM3 Reference Design

## Maintainer

* Rashed Sarwar

## Authors

* Rashed Sarwar

## Documentation

* [Mars AX3 PM3 Reference Design documentation](./doc/Mars_AX3_PM3.pdf)
* Enclustra Application Notes
  - [I2C AppNote](https://github.com/enclustra/I2CAppNote)
  - [Gigabit Ethernet AppNote](https://github.com/enclustra/GigabitEthernetAppNote)
  - [ZynqMP Video AppNote](https://github.com/enclustra/ZynqMpVideoAppNote)
  - [ZynqMP Secure Boot AppNote](https://github.com/enclustra/ZynqMPSecureBootAppNote)

## Changelog
See [Changelog](changelog.md).

## Description
This repository contains the necessary files for creating the udp-dac reference design for all supported Mars AX3 module variants in combination with the Mars PM3 base board and D-TACQ AO420FMC.

### UDP packet description
The UDP packet is a 242 bytes of 121 16-bit signed integers in 2's complement. first 2 byes is 0x178 which indicates start of frame. Following 
120 2-byte signed integers correspondings to udp-device channels: `(device_id)+ch`, where `device_id` is the code entered using the 2 hex coded switches
and `ch` is the channel number starting from 0.

Packets are to be sent to port 32101->32101.

### device ID
Device ID is set using two hex switches 
- device ID is valid from 0 to 30 (5 bits)
- device ID of `0xff` is a dest setup which outputs a 1 hz sawtooth.
- the 8th, 7th and 8th bit is the device id switch can be used to set up multiple device with the same ID, therefore allowing 4 devices to have the same ID. 


### Device IP address
Device IP is set as the value assisgned from the hex sitch. 
- IP address is 10.0.0.SWITCH

### CONTROLLER IP address and INVALID DEVICE IDS
* invalid device ids: `0x1f, 0x3f, 0x7f, 0xff`
* therefore, asuming all possible combination are being deployed, the controller can only have one of these ip address, not the broadcast of course.

### Packet acknowledgement
the devices will send back a IP address that last sent the control packets, to the port 32100->32101. Ackedgement is every time the output is toggled, or every 1 second, which ever comes first.
This is why each device should have a wunite hex switch combination, so that each device has a unique ip address. setting multiple device with the same hex switch combination will still 
be controllable, but Ackedgement packets wont be valid. 

### Timeout
Hard coded timeout is 500 usec after which output of the dac is set to 0v. 


## Build instructions
Should be built with Vivado 2022.2 on ukaea-fpga. sourceh vivado from the root of the repository

```
 git clone git@git.ccfe.ac.uk:rsarwar/upd_dac_v3.git
 cd upd_dac_v3
 source /opt/Xilinx/Vivado/2022.2/settings64.sh
 vivado -nolog -nojournal  & 
```

Run the following command in the tcl console of vivado.

```source ./scripts/create_project.tcl```
