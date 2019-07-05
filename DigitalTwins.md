# DigitalTwins (DRAFT) #

[![PoC](https://i.giphy.com/media/XCsnIn6WlWNOeT2etZ/giphy.gif)](https://purl.org/rzr/digitaltwins-webthings-iotjs-20190512rzr#digitaltwins-webthings-iotjs-20190512rzr# "digitaltwins-webthings-iotjs-20190512rzr")


## TUTORIAL: ##

[![Tutorial](https://image.slidesharecdn.com/digital-twins-webthings-iotjs-20190512rzr-190522152521/95/digitaltwinswebthingsiotjs20190512rzr-1-638.jpg)](https://www.slideshare.net/slideshow/embed_code/key/LFn36BB9qPDRTn#digitaltwinswebthingsiotjs20190512rzr "tutorial")


## USAGE: ##


### SIMULATE: ###

The webthing is served and can be queried using http client

```sh
git clone https://github.com/rzr/twins ; cd twins
make start

url=http://localhost:8888

curl ${url}/properties
#| {"torso":0,"shoulder":0,"arm":0,"hand":0}

curl -X PUT -d '{ "arm": 42 }' $url/properties/arm
#| {"arm":42}
```

Then twin can be visualized using:

* http://rzr.github.io/twins/aframe/?url=http://localhost:8888


Next the device can be connected to mozilla-iot [[Gateway]]


### CLOUD: ###

```sh
url=https://twins.glitch.me
curl -X PUT -d '{ "arm": 42 }' $url/properties/arm
```

* http://twins.thing.cloudns.org/aframe/
* https://twins.glitch.me/properties
* https://glitch.com/edit/#!/twins


### PHYSICAL: ###

STM32F7 based [[MCU]] is running webthing-iotjs with [[IoTjs]] for NuttX (until [[TizenRT]] is supporting this board).

* http://twins.thing.cloudns.org/aframe/?url=http://webthing-host:8888

More details soon:

* https://github.com/pando-project/iotjs/pull/1884# (Merged)
* https://github.com/pando-project/iotjs/pull/1886# (Review)
* https://bitbucket.org/nuttx/nuttx/pull-requests/494/generic-auto-romfs/diff



For instance target

* http://rzr.github.io/twins/aframe/?url=http://192.100.0.243:8888

```sh
url=http://192.100.0.243:8888
curl -X PUT -d '{ "arm": 42 }' $url/properties/arm
curl -X PUT -d '{ "arm": -42 }' $url/properties/arm
```

## MORE: ##

* [[XR]] Notes
* https://community.st.com/s/feed/0D50X0000ArV5ykSQC
* https://github.com/rzr/webthing-iotjs/issues/3
* https://social.samsunginter.net/@rzr/102139995659879619
