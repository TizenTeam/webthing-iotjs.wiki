# ACTUATORS #

## INTRODUCTION: ##

In IoT and embedded world, sensors and actuators
are key components to interact with the external physical world,
which is the base of many use cases or [[Concept]]s.

While there is only two types of operations:

* READ: Measuring some physical amount of energy
* WRITE: Delivering some energy to some device that can alter an established situation

Some devices are combining both,
that's the reason sometimes actuators are sometimes mixed with sensors.

To avoid any ambiguity I'll use those 2 terms:

* Sensor for reading input data (sensing)
* Actuator for writing output data (acting)

In WoT context, those two elements are defined as properties which could be readable or writable,
other semantics are also used: BooleanProperty, OnOffProperty, BinarySensor, SwitchOnOff,
don't be confused.

Note that when real time monitoring is needed (for [[Sensor]])
you may consider to use webthing-node which is fully supporting websockets
(this is demonstrated by "Clap Sensor" part of "Smart Orchid" demo).


## DEMO: ##

To illustrate [[Concept]], watch Sensor part of the "Smart Orchid" demo video:

[![web-of-things-agriculture-20180712rzr.webm](https://s-opensource.org/wp-content/uploads/2018/07/web-of-things-agriculture-20180712rzr.gif)](https://player.vimeo.com/video/279677314#web-of-things-agriculture-20180712rzr.webm "Video Demo")

* <https://player.vimeo.com/video/279677314#web-of-things-agriculture-20180712rzr.webm>


The simplest use case is just basic interaction from the RaspberryPi's button to the artik ARTIK05x's LED.

To recap here are all elements we will explain in following chapters:

* ARTIK05s on board LED is simplest Actuator running on IoT.js and [[TizenRT]]
* "Button sensor" on RaspberryPi is simplest sensor running on IoT.js on RaspberryPi, 
  (connected to earlier Actuator via [[Gateway]])
* "Clap sensor" using webthing-node (on RaspberryPI)
* "Ambient Light" and "Temperature" using generic-sensor-lite connected to RaspberryPi
* "Moisture" Level Sensor on [[Extra]] Arduino [[MCU]] board
* Actuator RGB Lamp on ESP8266 [[MCU]]


## IO ##

[![IO.js](https://image.slidesharecdn.com/iot-js-inout-20180314rzr-180313204414/95/easy-iot-with-javascript-11-638.jpg)](https://www.slideshare.net/SamsungOSG/easy-iot-with-javascript/11)


### GPIO ###

General Purpose Input/Output interface is widely used digital communication (on/off):

NodeJS is supporting this with different external implementations,
the most generic one is using "sysfs" (Linux kernel interface
and thus provide genericity among different hardware (ARTIK, RPi etc):

* <https://github.com/EnotionZ/GpiO>

While IoT.js uses a built in module, which can be optionally enabled at built time:

* <https://github.com/Samsung/iotjs/blob/master/docs/api/IoT.js-API-GPIO.md>

Unfortunately API are not aligned, so I made an abstraction class to provide portability:

* Node.js:
  * <https://github.com/mozilla-iot/webthing-node/blob/master/example/platform/gpio/gpio-property.js>
  
* IoT.js:
  * <https://github.com/rzr/webthing-iotjs/blob/master/example/platform/gpio/gpio-property.js>

Note Raspberry Pi users might be used to "WiringPi" library,
it can be installed also as Node.js module:

* <https://www.npmjs.com/package/wiring-pi>
* <https://github.com/WiringPi/WiringPi-Node#readme>

To avoid rewriting GPIO calls, a wrapper class can be also used for IoT.js:

* <https://github.com/SamsungInternet/wiringpi-iotjs>


## ON/OFF ACTUATORS: ##

### LED ACTUATOR: ####

There are two onboard buttons that can be used on ARTIK 05x board,
check following IoT.js code (made for [[TizenRT]] but portable to other OS):

* https://github.com/TizenTeam/webthing-node/blob/sandbox/rzr/devel/artik/master/example/platform/artik05x-thing.js


### RELAY ACTUATOR: ###

If you can turn on a LED then code is same to control a relay that can power an other device.
All you need is to use or build an electronic circuit or use standalone module,
like "Flex RaspberryPi's hat":

[![flex-hat](https://camo.githubusercontent.com/764a65bf532303ff0bc7f007482fbf90d753f568/68747470733a2f2f7062732e7477696d672e636f6d2f6d656469612f44686d5038463458554141515348442e6a7067)](https://twitter.com/RzrFreeFr/status/1016001475401658370# "flex-pi-hat-gpio-mod")


"Smart Orchid Demo" was using [[Gateway]]'s GPIO Adapter, and relay is turning an USB fan (powered by 5V source).

Setup is done using the web UI:

* <http://gateway.local:8080/settings/addons#> Configure
* <http://gateway.local:8080/settings/addons/config/gpio-adapter#>

Configure adapter as:

* FlexRelay is GPIO "05" (aka Pin but in reality pin29) as "output/out"
* FlexRedLed : 26 as ouput
* FlexGreenLed : 19 as output
* FlexBlueLed : 13 as output
* FlexButton is GPIO "11" in input (active low)

Input GPIO need an extra configuration using BCM tool:

```sh
sudo cat /sys/kernel/debug/gpio
#|  gpio-11  (                    |sysfs               ) in  lo IRQ
which gpio || sudo apt-get install wiringpi ; gpio -g mode 11 up 
sudo grep 'gpio-11' /sys/kernel/debug/gpio
#| gpio-11  (                    |sysfs               ) in  hi IRQ
```

Then add each resources:


Watch previously explanations for ARTIK10 (to prototype an IoTivity thing but it's same problem):

* <https://www.slideshare.net/SamsungOSG/iotivity-tutorial-prototyping-iot-devices-on-gnulinux/26>
* <https://www.slideshare.net/SamsungOSG/iotivity-tutorial-prototyping-iot-devices-on-gnulinux/27>
* <https://www.slideshare.net/SamsungOSG/iotivity-tutorial-prototyping-iot-devices-on-gnulinux/28>


### RASPBERRY PI ###

Note that Pi's GPIOs input mode can be configured externally, using gpio tool.
IoT.js and npm's gpio module are not (yet) supporting this.

For example check Pi Hats like TrafficPHat (and its 3 buttons mini hat):

```sh
project="webthing-iotjs"
url="https://github.com/rzr/${project}"
branch="master"

mkdir -p "${url}/${branch}"
cd "${url}/${branch}"

git clone --recursive --depth 1 -b "$branch" "$url" && cd "$project"
make start/board/traffic-phat
```

## PWM: ##

Pulse width modulation can be used to produce sounds using buzzers, or control servo motors


### PWM ON EDISON: ###

Intel edison is supporting PWM, A passive buzzer can be connected on PWM0 (aka GPIO12) pin and ground.

* <https://github.com/mozilla-iot/webthing-node/pull/99#> (Merged)


### Experimental Robot: ###

  * <https://github.com/rzr/twins#>

```sh

curl https://webthing-iotjs-robot.glitch.me/properties
#| {"Hand":0,"Arm":0,"Shoulder":0,"Body":0}

curl -X PUT -d '{ "Hand": 45 }' https://webthing-iotjs-robot.glitch.me/properties/Hand
#| {"Hand":45}

curl https://webthing-iotjs-robot.glitch.me/properties
#| {"Hand":45,"Arm":0,"Shoulder":0,"Body":0}
```

Notes to follow about XR View and CAD design (GLTF)...

* <https://components101.com/sites/default/files/component_datasheet/SG90%20Servo%20Motor%20Datasheet.pdf#>


### PWM RESOURCES: ###

* <https://www.slideshare.net/rzrfreefr/digitaltwinswebthingsiotjs20190512rzr/14#>
* <https://github.com/djdeath/pwm/issues/2#> (Open)
* <https://github.com/EnotionZ/gpio/issues/60#> (Open)


## LICENSE: CC-BY-SA-4.0  ##

* <https://creativecommons.org/licenses/by-sa/4.0/#>
