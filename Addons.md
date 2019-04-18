# MOZILLA IOT GATEWAY ADD-ONS #

[[Gateway]] can be extended using addons

Originally published at:

* https://web.archive.org/web/20181208022842/https://s-opensource.org/2018/04/25/mozilla-iot-generic-sensors/
* https://github.com/rzr/webthing-iotjs/wiki/Addons


## Connecting sensors to Mozilla’s IoT Gateway ##

Here is an updated post about our first Mozilla’s IoT efforts,
the generic sensors adapter and specifically the gateway project
which is illustrating 
["Web Of Things"](https://en.wikipedia.org/wiki/Web_of_Things)
concept to create a decentralized Internet of Things,
using Web technologies.

Today we will focus on the gateway,
as it is the core component of the whole framework.
["Version 0.8.0 was released"](https://github.com/mozilla-iot/gateway/releases)
on begining of 2019,
so you can try it your own on Raspberry Pi.

The Raspberry Pi 3 is the reference platform, 2 is working fine too
but it should be possible to port to other single board computers
(supporting [[GnuLinux]] like 
[ARTIK](https://www.slideshare.net/rzrfreefr/webthingiotjstizenrtcdl201820181117rzr)
, etc).

The post will explain how to get started and 
how to establish basic automation using 
[I2C sensors on gateway’s device](https://discourse.mozilla.org/t/creating-i2c-add-on/26696/4)
along GPIO actuators (all with "PrivacyByDesign" or without any cloud connection).

To get started, first install the gateway according to
[project's straightforward instructions](https://iot.mozilla.org/gateway/):

[![mozilla-iot-gateway-sensors-20180406rzr](https://web.archive.org/web/20181129131920/https://s-opensource.org/wp-content/uploads/2018/04/mozilla-iot-gateway-sensors-20180406rzr-1024x576.png)](https://vimeo.com/263556462#mozilla-iot-gateway-sensors-20180406rzr# "mozilla-iot-gateway-sensors-20180406rzr")


### Prepare SD Card ###

To use adapter version 0.4.0 or later of gateway is needed,
but I encourage to install a fresh latest release.

Let's download the Raspbian based image
["gateway-0.8.0.img.zip"](https://github.com/mozilla-iot/gateway/releases/download/0.8.0/gateway-0.8.0.img.zip)
and dump contents of the 1.2 GB archive to SD card
(4GB should be enough as 3.2 GB will be used).

```sh
sudo apt-get install sudo wget unzip file # Adapt if not on Debian or derived

version="0.8.0" # Or later
url="https://github.com/mozilla-iot/gateway/releases/download/${version}/gateway-${version}.img.zip"

lsblk # Identify your sdcard adapter ie:
dev=/dev/disk/by-id/usb-Generic-TODO

sudo sync && file "$dev" 
wget -O- "$url" | funzip | sudo dd of="$dev" bs=8M oflag=dsync 
sync
```

### First boot ###

Next, install the SD card in your Raspberry Pi, 
(Older RPis could work too, even if you no wifi adapter).

When it has completed the first boot,
you can check that the Avahi daemon is registering "gateway.local" using 
[mDNS (multicast DNS)](https://en.wikipedia.org/wiki/Multicast_DNS)

It should takes a couple of minutes, if unsure you can try to ping 'gateway.local'.


### Logging in ###

Either you connect to the gateway by WiFi or Wired (running in your LAN),
for later case you should be able to access the web server by a fixed address.

If WiFi adapter is present on your RPI
then first page will be redirected to WiFi configuration page:

```
URL: http://gateway.local/wifi-setup
Connect to a Wi-Fi network?

...
@TizenHelper
FreeWifi_secure
public
...

[Skip]
```

We can skip it for now, but pressing the bottom button.

```
URL: http://gateway.local/connecting

Wi-Fi setup skipped

The gateway is now being started.
Navigate to gateway.local in your web browser
while connected to same network as the gateway to continue setup.

Note: If you are unable to load gateway.local, 
look up the gateway's IP address on your router.
```

After a short delay, the user should be able to reconnect to the entry page:

```
URL: http://gateway.local/

Welcome
Choose a secure web address for your gateway:
.mozilla-iot.org

[X] Please keep me updated about new features and contribution opportunities. Privacy Policy

[Skip]
```

The gateway can be registered on mozilla.org for remote management,
but we can skip this for now.

Then administrator is now welcome to register new users:

```
URL: http://gateway.local/signup/

Welcome

Create your first user account:

Name: [user]
Email: [user@localhost]
Password: [password]
Confirm Password: [password]

[Next]
```

Now we’re ready to use it:

```
URL: http://gateway.local/things

No devices yet. Click + to scan for available devices.

[+]

[Menu:]

[Things]
[Rules]
[Floorplan]
[Settings]
[Log out]
```


### Filling dashboard ###

You can start filling your dashboard with Virtual Resources,

First hit the "burger menu" icon on top left,
go to "settings" page, and then go to the "addons" page,
press on button left "+" button.


```
URL: http://gateway.local/settings/addons/discovered

virtual-things-adapter 0.1.4
Mozilla IoT Virtual Things Adapter
by Mozilla IoT
```
Here you can "Add" a "Virtual Things" adapter, 
it will be then download from community repository,
and status will change from  "Installing..." to "Added"

Then get back to previous page using top left "back" arrow.

It should be listed along ThingURLAdapter on the adapters page:

```
URL: http://gateway.local/settings/adapters

ThingURLAdapter (thing-url-adapter)
VirtualThingsAdapter (virtual-things)
```

You can then go back to the "Things" page (it’s the first entry in the menu):

We can start adding "things" by pressing the bottom "+" icon.

```
URL: http://gateway.local/things

Virtual On/Off Color Light
Color Light

[Save]
```

Then press "Done" at bottom of list.

From this point, you can decide to control a virtual lamp from the UI, 
and even establish some basic rules (second entry in menu) 
with more virtual resources.

[![virtual-things](https://web.archive.org/web/20181129204959/https://s-opensource.org/wp-content/uploads/2018/04/virtual-things-1024x795.png)](https://www.slideshare.net/rzrfreefr/mozillathingsfosdem2019/19# "virtual-things")


### Sensing Reality ###

Because IoT is not about virtual worlds
([https://social.samsunginter.net/@rzr/101867385704982854](is it?)), 
let’s see how to deal with the physical world using sensors and actuators.

For sensors, there are many way to connect them to computers
using analog or digital inputs on different buses.

To make it easier for applications developers, this can be abstracted by following
[W3C’s generic sensors API](https://w3c.github.io/sensors/).

While working on IoT.js‘s modules, I made a 
["generic-sensors-lite"](https://www.npmjs.com/package/generic-sensors-lite)
module that abstracted a couple of I2C drivers from the NPM repository. 

To verify the concept, I have made an 
[adapter for Mozilla’s IoT Gateway (which is running Node.js)]([https://github.com/rzr/mozilla-iot-generic-sensors-adapter)
, so I published the generic-sensors-lite NPM module first for NodeJs (it's supporting both runtimes).


Of course you’ll need at least one real sensor attached to the I2C pin of the board.
Today only 3 modules are supported:

* [BH1750](https://www.gearbest.com/development-boards/pp_70483.html?vip=964144): for [measuring illuminance](https://www.slideshare.net/SamsungOSG/iotivity-from-devices-to-the-cloud-71867171/14#) (module is about 1 or 2 USD)
* BMP085: for measuring temperature, or any compatible sensor (ie: BMP180)
* TCS34725: [color sensor](https://github.com/samsunginternet/color-sensor-js)


### Install mozilla-iot-generic-sensors-adapter ###


The addon landed in repository so the procedure is same:

Go to addon menu, select, add, it's trivial

```
URL: http://gateway.local/settings/addons

Generic Sensors 0.0.8 Generic Sensors devices support....
```

Then add our sensors things:

```
URL: http://gateway.local/things

Ambient Light Sensor
(Multi Level Sensor)
[Save]

Color Sensor
(Custom thing)
[Save]

Temperature Sensor
(Multi Level Sensor)
[Save]
```

Then "Done" button at bottom of page.

Then they will appear on page and they should be turned on individually on respective page:

* http://gateway.local/things/generic-sensors-0# (Ambiant)
* http://gateway.local/things/generic-sensors-1# (Color)
* http://gateway.local/things/generic-sensors-2# (Temperature)


To get value updated in the UI, they need to be turned on first

If you have or want other sensors to be supported it is possible,
please let me know about supporting in:
[new sensors drivers in generic-sensors-lite](https://github.com/rzr/generic-sensors-lite/issues)


Note, 
If you dare to develop new features
[I2C bus is enabled by default](https://github.com/mozilla-iot/gateway/pull/886), 
Just enable SSH and clone the adapter on device:

```sh
url=https://github.com/rzr/mozilla-iot-generic-sensors-adapter
dir=${HOME}/.mozilla-iot/addons/generic-sensors-adapter
git clone --depth 1 $url $dir
cd $dir
npm install
```


## SIMULATE ##

If you don't have the sensors, they can be mocked using "simulator" controllers,

For example the Color Sensor is removed, 
it can be edited from adaptor's schemas:

From Menu / Settings / Addons /  Generic Sensors / Configure

```
URL: http://gateway.local/settings/addons/config/generic-sensors-adapter

generic-sensors
(...)
type: customSensor
sensorType: colorSensor
sensorController: tcs34725
(...)
```

Replace "sensorController" value to "simulator", and press Apply.
Then back to "things" page, add the "Color Sensor" ,
turn it on and you'll see the color updated randomly each seconds.

Note that color sensor is 
[not yet an approved "W3C generic sensor"](https://github.com/w3c/ambient-light/issues/9#)
but it can be a good example to learn IoT.js, WebThings or even do some
[UI/XR experiments](https://github.com/samsunginternet/color-sensor-js#)


## RESOURCES: ##

* https://github.com/rzr/webthing-iotjs/wiki/Sensor
* https://github.com/rzr/webthing-iotjs/wiki/Gateway
* https://web.archive.org/web/20180928033135/https://s-opensource.org/category/internet-of-things/
* https://web.archive.org/web/20180928033135/https://s-opensource.org/tag/artik 
* https://web.archive.org/web/20180928033135/https://s-opensource.org/tag/raspbian
* https://web.archive.org/web/20180928033135/https://s-opensource.org/tag/pi
* https://web.archive.org/web/20180928033135/https://s-opensource.org/tag/iotjs
* https://github.com/rzr/mozilla-iot-generic-sensors-adapter
* https://github.com/rzr/generic-sensors-lite


## LICENSE ##

* https://creativecommons.org/licenses/by-sa/4.0/

<!--  LocalWords: 
 -->
