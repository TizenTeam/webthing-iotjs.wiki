# MICRO CONTROLLERS: #


## INTRODUCTION: ##

In IoT domain Micro controllers (MCU) are very popular,
because of low cost and low consumption.

Arduino boards are very popular in academics or DiY communities,
then API were ported to other micro controllers than Atmel,
like espresif ESP8266, ESP32 etc.

Mozilla's is supporting Arduino API for through this SDK project:

* <https://github.com/mozilla-iot/webthing-arduino>


The supported language to program MCU webthings is currently C/C++.

Note that IoT.js is also targeting constrained devices
(like ARTIK05x on [[TizenRT]] or STM32 on NuttX).

[![mcu](https://image.slidesharecdn.com/tizen-iotivity-mcu-20161029rzr-161031184157/95/iot-from-arduino-microcontrollers-to-tizen-products-using-iotivity-21-638.jpg)](https://www.slideshare.net/SamsungOSG/iot-from-arduino-microcontrollers-to-tizen-products-using-iotivity/21)

So to recap, MCUs can serve WebThings API for Mozilla [[Gateway]] either in native language (C/C++)
or using script runtime ([[IotJs]], uPython, enventually Lua too?)
but [[Gateway]] is too resource consuming for that.


## DEMO: ##

"Smart Orchid Demo" showed a light controller and arduino moisture sensor:

* <https://player.vimeo.com/video/279677314#web-of-things-agriculture-20180712rzr.webm>

[![web-of-things-agriculture-20180712rzr.webm](https://s-opensource.org/wp-content/uploads/2018/07/web-of-things-agriculture-20180712rzr.gif)](https://player.vimeo.com/video/279677314#web-of-things-agriculture-20180712rzr.webm "Video Demo")


A moisture [[sensor]] is just plugged on analog pin
(and +5v GND, the digital pin was not used here,
but it can be used for other boards without analog like RaspberryPi 
and use potentiometer as "hardware threshold").


## MORE WITH STM32 ##

Update: It's is working for me, I can explain more, ask me at:

* <https://github.com/rzr/webthing-iotjs/issues/3>


[[IotJs]] is also supporting [[NuttX]] kernel on STM32F7.

Track status at:

* <https://github.com/rzr/webthing-iotjs/issues/3> (Closed)

More hints shared at:

* <https://mastodon.social/@rzr/101245261494651076>


Hints and work in progress:

```sh
git clone -b sandbox/rzr/nuttx/devel https://github.com/rzr/rzr-wip/ ; cd rzr-wip
make nuttx/devel
make iotjs/devel # Enable IoT.js on 2d build
```


### STM32F7 ###

[[IoTjs]] is running on Nucleo-f767zi on [[NuttX]] OS:

Usage:

```sh
mount -t procfs /proc ; mkdir /tmp ; mount -t tmpfs /tmp ; df
ifconfig ; ifdown eth0 ; ifconfig eth0 hw 00:80:E1:34:ff:ff; 
ifconfig ifup eth0; renew eth0; ifconfig
ifconfig ping 8.8.8.8 ; ping ifconfig.me 
cd /tmp/ ; wget http://ifconfig.me/ip ; cat ip
cd /tmp ; echo "console.log(process)" > p.js; iotjs p.js
```

#### SUPPORT ####


* ADC: ADC0 (=ADC1_3)
* CAN: TODO
* GPIO: WIP (LED, TODO: button)
* I2C: TODO
* PWM: 4
* SPI: TODO
* UART: TODO

[![Nucleof767ZI](https://cf.mastohost.com/v1/AUTH_91eb37814936490c95da7b85993cc2ff/socialsamsunginternet/media_attachments/files/000/015/225/original/0d874cce3c8913dd.png)](https://social.samsunginter.net/@rzr/102350213105279661#Nucleof767ZI# "Nucleof767ZI")


##### ADC: ####

* <http://www.nuttx.org/Documentation/NuttxPortingGuide.html#analogdrivers>
* <https://youtu.be/oSowWYLDDRI# B20K>


#### PWM: #####

* <https://youtu.be/1DWK77Djg6Y#>

#### GPIO: ####

* https://bitbucket.org/nuttx/nuttx/pull-requests/913# (Merged)

```sh
nsh>  ls -l /dev/gpout1
 crw-rw-rw-       0 /dev/gpout1
nsh> gpio  /dev/gpout1
Driver: /dev/gpout1
  Output pin:    Value=1
nsh> gpio -o 0  /dev/gpout1
Driver: /dev/gpout1
  Output pin:    Value=1
  Writing:       Value=0
  Verify:        Value=0
nsh> gpio -o 1  /dev/gpout1
Driver: /dev/gpout1
  Output pin:    Value=0
  Writing:       Value=1
  Verify:        Value=1
nsh> 

```

#### PINOUT: ####

* <https://os.mbed.com/platforms/ST-Nucleo-F767ZI/>
* PB1 @ CN12: 12th from top on right

[![STM32](https://image.slidesharecdn.com/digital-twins-webthings-iotjs-20190512rzr-190522152521/95/digitaltwinswebthingsiotjs20190512rzr-15-1024.jpg)](https://www.slideshare.net/rzrfreefr/digitaltwinswebthingsiotjs20190512rzr# "STM32")


#### STATUS ####

* <https://bitbucket.org/nuttx/nuttx/pull-requests/816#> (Merged) 
* <https://github.com/pando-project/libtuv/pull/136#> (Merged)
* <https://github.com/pando-project/jerryscript/pull/2838#> (Merged)
* <https://github.com/pando-project/iotjs/pull/1867#> (Merged)
* <https://bitbucket.org/nuttx/nuttx/pull-requests/859/nucleo-144-regenerate-f767-netnsh/diff#> (Merged)
* <https://bitbucket.org/nuttx/nuttx/issues/153/crash-on-mm_takesemaphore-in-pwm_register#> (Resolved)
* <https://bitbucket.org/nuttx/nuttx/pull-requests/860#> (Merged)
* <https://github.com/pando-project/iotjs/pull/1869#> (Merged)
* <https://bitbucket.org/nuttx/nuttx/pull-requests/862#> (Merged)
* <https://bitbucket.org/nuttx/nuttx/pull-requests/898#> (Merged)
* <https://community.st.com/s/feed/0D50X0000ArV5ykSQC#>


### ARDUINO ###

Alternatively arduino framework can be used with a couple of fixes:

* https://github.com/stm32duino/STM32Ethernet/pull/17# (Merged)
* https://github.com/stm32duino/Arduino_Core_STM32/pull/401# (Merged)
* https://github.com/mozilla-iot/webthing-arduino/pull/41# (Merged)


### NUTTX ###

* <https://github.com/lws-project/iotjs/blob/master/docs/build/Build-for-STM32F4-NuttX.md>
* <https://github.com/lws-project/iotjs/blob/master/docs/targets/nuttx/stm32f4dis/IoT.js-API-Stm32f4dis.md#gpio-pin>
* <https://www.youtube.com/watch?v=VXsTLzI6idA#> GPIO


### MISC ###

* <https://www.youtube.com/watch?v=VXsTLzI6idA>
* <https://bitbucket.org/nuttx/nuttx/src/master/configs/nucleo-144/README.txt>
* <http://nuttx.org/doku.php?id=wiki:howtos:port-drivers_stm32f7>
* <https://bitbucket.org/nuttx/nuttx/commits/f06a2cabb578#chg-configs/nucleo-144/src/stm32_pwm.c>


## ESP8266: RGB LAMP ##

Note: [[IotJs]] is not used here, only [[Arduino]] API.

Developing webthing on Arduino APIs or compatible platforms
such as Espressif ESP8266 or ESP32

Once your have setup build tool,
Developing is pretty straight forward, and it has been covered elsewhere:

* https://s-opensource.org/2018/06/21/webthing-iotjs/
* https://www.crowdsupply.com/anavi-technology/light-controller/updates/connecting-anavi-light-controller-to-mozilla-iot-gateway
* http://esp8266.net/
* http://esp32.net/

The RGB Lamp code is upstreamed at:

* https://github.com/mozilla-iot/webthing-arduino/tree/master/examples/RGBLamp

Watch video for more:

* https://www.slideshare.net/SamsungOSG/the-complex-iot-equation-and-floss-solutions-101449596/10

[![webthing-esp8266-webapp-20180602rzr](https://i.vimeocdn.com/video/704744529.jpg)](https://www.slideshare.net/SamsungOSG/the-complex-iot-equation-and-floss-solutions-101449596/10 "webthing-esp8266-webapp-20180602rzr Demo video")



## ARDUINO: LEVELSENSOR ##

Note: [[IotJs]] is not used here, only [[Arduino]] API.

Since I shared a slightly more advanced example that handle ADC port,
it was used to monitor the moisture of the ground of a plant, or any analogic sensor:

* <https://github.com/mozilla-iot/webthing-arduino/tree/master/examples/LevelSensor>


To rebuild, just use GNU make: 

```sh
git clone https://github.com/mozilla-iot/webthing-arduino ; cd webthing-arduino
make
```

for reference a docker file has been upstreamed:

* <https://github.com/mozilla-iot/webthing-arduino/blob/master/Dockerfile>

```sh
sudo=$sudo # In not configured for $USER
sudo apt-get install docker.io # Or adapt
$sudo docker build https://github.com/mozilla-iot/webthing-arduino.git
# AVR Memory Usage
# ----------------
# Device: atmega2560
# Program:   40136 bytes (15.3% Full)
# (.text + .data + .bootloader)
# Data:       1451 bytes (17.7% Full)
# (.data + .bss + .noinit)
```

If you prefer you can setup IDE and do the manual configuration.

Note, hardware side, I used an Arduino mega with Ethernet Shield
(
<a href='https://www.slideshare.net/SamsungOSG/iotivity-tutorial-prototyping-iot-devices-on-gnulinux/41'>
same one in this IoTivity 1.2 "arduino switch" demo
</a>
)


## MORE WITH TIZEN:RT ##

[[TizenRT]] OS is also targeting lower class devices, 
currently hardware support is limited to a few platforms like ARTIK05x 
and a few others plus QEmu.

The key feature for Javascript developers is IoT.js support, this mean 
code can be portable from on GNU/Linux OS to contrained devices
without any rebuild effort, which is is not the case of Arduino compabible devices.


#### STATUS: UPSTREAMED ####

Related Upstreamed contributions:

* <https://github.com/mozilla-iot/webthing-arduino/pull/8#> (Released in v0.2.0)
* <https://github.com/mozilla-iot/webthing-arduino/pull/23#> (Released in v0.4.1)
* <https://github.com/mozilla-iot/webthing-arduino/pull/24#> (Merged)
* <https://github.com/mozilla-iot/webthing-arduino/pull/25#> (Merged)
* <https://github.com/mozilla-iot/webthing-arduino/pull/26#> (Merged)

For reference code was developed in this repo: (but most of it is upstreamed)

* <https://github.com/TizenTeam/webthing-esp8266>

Possible open tasks:

* TODO: refactor to handle Arduino's WiFi shield too
* TODO: port iotjs to arduino/ESP and compare performance


## RESOURCES ##

* <https://bitbucket.org/nuttx/nuttx/pull-requests/818#> (ESP)
* <https://github.com/opendata-stuttgart/sensors-software/issues/33#> (Open)


## LICENSE: CC-BY-SA-4.0  ##

* <https://creativecommons.org/licenses/by-sa/4.0/#>
