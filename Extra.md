# EXTRA #

## EXTRA: ARDUINO AND ESP: ##

Developing webthing on Arduino APIs or compatible platforms
such as Espressif ESP8266 or ESP32

Once your have setup build tool,
Developing is pretty straight forward, and it has been covered earlier:

* https://s-opensource.org/2018/06/21/webthing-iotjs/
* https://github.com/mozilla-iot/webthing-arduino

"Smart Orchid Demo" showed a light controller and arduino moisture sensor:

The RGB Lamp code is upstreamed at:

* https://github.com/mozilla-iot/webthing-arduino/tree/master/examples/RGBLamp

Since I shared a slightly more advanced example that handle ADC port,
it was used to monitor the moisture of the ground of a plant.

* https://github.com/mozilla-iot/webthing-arduino/tree/master/examples/LevelSensor

Hardware side, I used an Arduino mega with Ethernet Shield
(<a href='https://www.slideshare.net/SamsungOSG/iotivity-tutorial-prototyping-iot-devices-on-gnulinux/41'>same one in this IoTivity 1.2 "arduino switch" demo</a>)

A moisture sensor is just plugged on analog pin (and +5v GND, the digital pin was not used here, but it can be used for other boards without analog like RaspberryPi and use potentiometer as "hardware threshold").

* TODO: refactor to handle Arduino's WiFi shield too

* TODO: port iotjs to arduino and compare perfs

For reference code was developed in this repo: (but most of it is upstreamed)

* https://github.com/TizenTeam/webthing-esp8266

[![webthing-esp8266-webapp-20180602rzr](https://i.vimeocdn.com/video/704744529.jpg)](https://www.slideshare.net/SamsungOSG/the-complex-iot-equation-and-floss-solutions-101449596/10 "Demo video")


### EXTRA: ACTIVITY PUB: ###

For the "Smart Orchid" notification service, it's relying on W3C Activity Pub and Mastodon FLOSS.

To try IoT.js, I made a simple command line client to the mastodon network, it's also compatible with node,
check related infos to use and setup account:

* https://github.com/rzr/mastodon-lite
* https://www.npmjs.com/package/mastodon-lite

Then I implemented a thing (works with node or iotjs):

* https://github.com/TizenTeam/webthing-node/blob/sandbox/rzr/devel/artik/master/example/actuator-mastodon.js
* https://github.com/TizenTeam/webthing-node/blob/sandbox/rzr/devel/artik/master/example/mastodon-thing.js


Note, If you want to use earlier GNU social instance
it should work same or be easy to adapt.

* TODO: Create adapter for gateway
