# TIZENRT #


## INTRODUCTION: ##

While Tizen GNU/Linux based Operating System is powering high end devices like TV, Wearables and most devices
with rich rendering, it's not designed to target low end IoT devices or baterry powered small appliances.

Tizen:RT wants to address more devices and reusing API or concepts deployed in his older brother.

If you are interested for a summary overview check this short presentation of TizenRT:

[![TizenRT](https://image.slidesharecdn.com/tizenrtlpwan20180204rzr-180205165016/95/tizen-rt-a-lightweight-rtos-platform-for-lowend-iot-devices-6-638.jpg#tizenrt)](https://www.slideshare.net/SamsungOSG/tizen-rt-a-lightweight-rtos-platform-for-lowend-iot-devices/6)

* https://www.slideshare.net/SamsungOSG/tizen-rt-a-lightweight-rtos-platform-for-lowend-iot-devices
* https://archive.fosdem.org/2018/schedule/event/tizen_rt/

For deeper understanding the following link might be useful too:

* https://source.tizen.org/documentation/tizen-rt/tizen-rt-long-term-goals


## IOTJS ON TIZENRT: ##

IoT.js is part of Tizen:RT, and current master branch is providing some facilities to use an older IoT.js version,
but it can be upgraded.

[![TizenRT-architecture](https://image.slidesharecdn.com/tizenrtlpwan20180204rzr-180205165016/95/tizen-rt-a-lightweight-rtos-platform-for-lowend-iot-devices-10-638.jpg#tizenrt-arch)](https://www.slideshare.net/SamsungOSG/tizen-rt-a-lightweight-rtos-platform-for-lowend-iot-devices/10)


## WEBTHING-IOTJS ON TIZENRT: ##

To replicate WEBTHING-IOTJS ON ARTIK05Xs demo, 
please jump to the ARTIK chapter,
that automated all tasks on development branch.

But if you need/want to work on your or master TizenRT branch,
you'll have to manually do extra following steps:


### SETUP TIZEN:RT ENV ###

If hurry you can skip this step and rely on helper scripts explaines in later ARTIK chapter.

Or follow the supported documentation, to install tools and build and deploy sample image.

* https://github.com/Samsung/TizenRT
* https://source.tizen.org/documentation/tizen-rt/


### UPGRADE: IOTJS ###

Again, if hurry you can rely on helper scripts and skip this chapter.

Currently webthing-iotjs not supporting the version of IoT.js shipped into Tizen:RT,
so it should be upgraded, by just applying this changes set:

* https://github.com/Samsung/TizenRT/pull/2018# (Status: under review)
* https://github.com/TizenTeam/TizenRT
* https://github.com/TizenTeam/libtuv


### CONFIGURE: IMAGE TO RUN IOT.JS ##

Again, this chapter can be skipped if using helper config made for ARTIK05X,
(but you'll have to configure WiFi anyway).

[![iotjs-tizen-rt](https://image.slidesharecdn.com/tizenrtlpwan20180204rzr-180205165016/95/tizen-rt-a-lightweight-rtos-platform-for-lowend-iot-devices-21-638.jpg)](https://www.slideshare.net/SamsungOSG/tizen-rt-a-lightweight-rtos-platform-for-lowend-iot-devices/21)

To rebuild Tizen:RT with IoT.js 
my upstreamed launcher app should be enabled,
ROMfs enabled, WiFi configured as explained:

* https://github.com/Samsung/TizenRT/blob/master/docs/HowToUseIoTjs.md

Or start on existing "iotjs" configuration for ARTIK05x

Finally javascripts should placed in contents subdir, as explained upstream:

More infomation about building IoT.js master branch:

* https://github.com/Samsung/iotjs/wiki/Build-for-ARTIK053-TizenRT

Status: Merged

* https://github.com/Samsung/TizenRT/pull/1982# (Status: Merged)
* https://github.com/Samsung/TizenRT/pull/2009# (Status: Merged)


## WEBTHING-IOTJS ON ARTIK05X: ##

I made some helper scripts to setup and rebuild it all with a single make command.

```shell
project="tizenrt"
url="https://github.com/tizenteam/tizenrt"
branch="sandbox/rzr/devel/webthing/master"
git clone --recursive --depth 1 -b "$branch" "$url" ; cd "$project"
make menuconfig # Configure WiFi to connect your hotspot (HowToUseIoTjs.md)
make demo # Add tty=/dev/ttyUSB1 # Add this if not detected properly
```

It was tested on ARTIK055s and ARTIK053s but should be also working on ARTIK053,
just override machine variable in any make calls like

ie:

    make menuconfig demo machine=artik053s tty=/dev/ttyUSB1

Default configuration connecting to "public" hotspot might not work,
so you'll have to change settings to set your WiFi router credentials 
(typically for WPA2 set Auth=5 
You need to run menuconfig again and edit credentials, (typically for WPA2: Auth=4 and Enc=5 or 4)

* https://github.com/Samsung/TizenRT/blob/master/docs/HowToUseIoTjs.md

Then on reboot, if connecting, note IP from terminal's log.

Then device can be then added to [[Gateway]] from the Web dashboard:

* Got to settings page of [[Gateway]]
* Check that adapter is loaded in "adapter page"
* It not then add "Web Thing : Native web thing support" plugin listed on "addon page"
* Then in the thing menu press the (+) button to add thing, at bottom of page click "add by URL"
* Enter http://$ip:$port and save and add, it should be displayed minimized on main screen or expended form:

![ARTIK05x](https://camo.githubusercontent.com/c3db9783f1c00fe24ac29d19d007b9b9c0bddb24/68747470733a2f2f7062732e7477696d672e636f6d2f6d656469612f446a716f4a56415734414577354a342e6a7067)

* Status: Devel (Snapshot)
  * https://github.com/TizenTeam/webthing-node/tree/sandbox/rzr/devel/artik/master/


## MORE RESOURCES: ###

* https://www.artik.io/
* https://developer.artik.io/documentation/artik-05x/getting-started/board-ref.html# (Pinout)
* https://s-opensource.org/2018/06/21/webthing-iotjs/
* https://github.com/Samsung/TizenRT/pull/2117#issuecomment-416161850


## LICENSE: ##

* https://creativecommons.org/licenses/by-sa/4.0/
