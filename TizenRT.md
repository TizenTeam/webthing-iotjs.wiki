# IOTJS ON TIZENRT: #

IoT.js is part of Tizen:RT, check related intructions:

* https://github.com/Samsung/TizenRT/blob/master/docs/HowToUseIoTjs.md
* https://github.com/Samsung/iotjs/wiki/Build-for-ARTIK053-TizenRT
* https://github.com/Samsung/TizenRT


To replicate WEBTHING-IOTJS ON ARTIK05X demo, please jump to next chapter,
that automated most tasks.

But if you need/want to work on your TizenRT branch,
you'll have to manually do extra following steps:

Unfortunately current release is outdated, webthing-iotjs not supporting it yet,
so better update IoT.js in Tizen:RT.

* TODO: Track upstreaming:
  * https://github.com/Samsung/TizenRT/pull/2018# (Status: In Progress)
  * https://github.com/TizenTeam/TizenRT
  * https://github.com/TizenTeam/libtuv


To rebuild Tizen:RT with IoT.js 
my upstreamed launcher app should be enabled,
ROMfs enabled, WiFi configured.

* https://github.com/Samsung/TizenRT/pull/1982# (Status: Merged)

Or start on existing "iotjs" configuration for ARTIK:
* https://github.com/Samsung/TizenRT/pull/2009# (Status: Merged)

Finally javascripts should placed in contents subdir.

If you are interested in understanding more TizenRT in the context of this demo,
the following links might be useful:

* https://www.slideshare.net/SamsungOSG/tizen-rt-a-lightweight-rtos-platform-for-lowend-iot-devices
* https://archive.fosdem.org/2018/schedule/event/tizen_rt/
* https://source.tizen.org/documentation/tizen-rt/tizen-rt-long-term-goals


## WEBTHING-IOTJS ON ARTIK05X: ##

I made some script helpers to rebuild it all with a single make command,
It was successfuly tested on ARTIK055s and ARTIK053s,
but this work is still in progress.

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

Note IP from terminal log:


Then device can be added from [[Gateway]]'s dashboard:

* Got to settings page of [[Gateway]]
* Add "Web Thing : Native web thing support" plugin listed on "addon page"
* Check that adapter is loaded in "adapter page" : ThingURLAdapter thing-url-adapter 
* Add thing by URL: http://$ip:$port

![ARTIK05x](https://camo.githubusercontent.com/c3db9783f1c00fe24ac29d19d007b9b9c0bddb24/68747470733a2f2f7062732e7477696d672e636f6d2f6d656469612f446a716f4a56415734414577354a342e6a7067)


## RESOURCES: ##

* Relate to: [[Extra]], [[Gateway]], [[MCU]], [[Sensors]]
* https://www.artik.io/
* https://developer.artik.io/documentation/artik-05x/getting-started/board-ref.html# (Pinout)
* https://s-opensource.org/2018/06/21/webthing-iotjs/


## LICENSE: ##

* https://creativecommons.org/licenses/by-sa/4.0/
