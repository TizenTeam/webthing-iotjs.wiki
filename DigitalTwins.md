# DigitalTwins (DRAFT) #

[![PoC](https://i.giphy.com/media/XCsnIn6WlWNOeT2etZ/giphy.gif)](https://purl.org/rzr/digitaltwins-webthings-iotjs-20190512rzr#digitaltwins-webthings-iotjs-20190512rzr# "digitaltwins-webthings-iotjs-20190512rzr")


## TUTORIAL: ##

[![Tutorial](https://image.slidesharecdn.com/digital-twins-webthings-iotjs-20190512rzr-190522152521/95/digitaltwinswebthingsiotjs20190512rzr-1-638.jpg)](https://www.slideshare.net/slideshow/embed_code/key/LFn36BB9qPDRTn#digitaltwinswebthingsiotjs20190512rzr "tutorial")


## USAGE: ##


### SIMULATE: ###

* http://twins.thing.cloudns.org/aframe/
* https://rzr-twins.glitch.me/properties
* https://glitch.com/edit/#!/rzr-twins

```sh
url=https://rzr-twins.glitch.me
curl -X PUT -d '{ "Arm": 42 }' $url/properties/Arm
```

### PHYSICAL: ###

STM32F7 based [[MCU]] is running webthing-iotjs with [[IoTjs]] for NuttX (until [[TizenRT]] is supporting this board).

* http://twins.thing.cloudns.org/aframe/?url=http://webthing-host:8888


## MORE: ##

* [[XR]] Notes
* https://community.st.com/s/feed/0D50X0000ArV5ykSQC
* https://github.com/rzr/webthing-iotjs/issues/3

