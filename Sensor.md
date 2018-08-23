# SENSORS #


## EXTRA: USING SENSORS AND ACTUATORS: ##

Note: It's possible to use I2C sensors on IoT.js but since some sensors changes are not yet upstreamed,
this chapter will explain using node.

"Smart Orchid Demo" showed a clapsensor, which is basically just a GPIO input of KY-037's digital pin

* https://github.com/TizenTeam/webthing-node/blob/sandbox/rzr/devel/artik/master/example/toggle-gpio-binary-sensor-thing.js

I used it on a Raspberry Pi using node, but it should work on any other device.


Demo also feature some I2C sensors, they were using nodejs runtime:

Check supported sensors in this high level wrapper to drivers:

* https://github.com/rzr/generic-sensors-lite

For now I recommend to use either BH1650 or BMP082 modules,
community implemented drivers,
which are supported by NPM community,
since my fixes were upstreamed.

[![mozilla-iot-gateway-sensors-20180406rzr](https://image.slidesharecdn.com/webthing-floss-iot-20180607rzr-180609030543/95/the-complex-iot-equation-and-floss-solutions-19-638.jpg)](https://www.slideshare.net/SamsungOSG/the-complex-iot-equation-and-floss-solutions-101449596/21 "mozilla-iot-gateway-sensors-20180406rzr Video Demo")


For the record I used this PiHat, and modified it to plug additional sensor in (clap):

* https://www.tindie.com/products/anavi/anavi-flex-raspberry-pi-hat-for-iot/
* https://github.com/AnaviTechnology/anavi-flex/issues/1#issuecomment-274616910

Note that "generic-sensor-lite" module can be also used on gateway using this adapter already released since mozilla-iot-gateway-0.4:

* https://github.com/rzr/mozilla-iot-generic-sensors-adapter/
* https://github.com/TizenTeam/addon-list

[![flex-hat](https://camo.githubusercontent.com/764a65bf532303ff0bc7f007482fbf90d753f568/68747470733a2f2f7062732e7477696d672e636f6d2f6d656469612f44686d5038463458554141515348442e6a7067)](https://twitter.com/RzrFreeFr/status/1016001475401658370# "flex-pi-hat-gpio-mod")


## IO RESOURCES: ##

* https://github.com/TizenTeam/node-blinkt
* https://github.com/TizenTeam/iotjs-modules
* https://github.com/rzr/iotjs-async
* https://github.com/TizenTeam/bmp085-sensor
* https://github.com/TizenTeam/bmp085
* https://github.com/TizenTeam/bh1750
* https://github.com/TizenTeam/gateway
