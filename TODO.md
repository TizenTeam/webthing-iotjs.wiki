# TODO #

Work in progress to be documented in separate pages.

## MQTT ##

IoT.js is supporting MQTT protocol, so it's straight forward to build a bridge:

* https://www.slideshare.net/rzrfreefr/mozillathingsfosdem2019/22

Then it could be a good exercise to port nanomsg to IoT.js, and then make an adapter for moziot,
the other simpler approach is to use nodejs (I can share ported code ask me)

And then next one can try to do a RUST version:

* https://github.com/hobinjk/mqtt-adapter/issues/2 (Open)

[![mqtt](https://cf.mastohost.com/v1/AUTH_91eb37814936490c95da7b85993cc2ff/socialsamsunginternet/preview_cards/images/000/004/349/original/031ec08b4344e8e7.jpeg)](https://www.slideshare.net/rzrfreefr/mozillathingsfosdem2019/22 "MQTT")


## XR ##

Demos:

* https://social.samsunginter.net/@rzr/101564201618024415
* https://glitch.com/~gulliver-webxr-iot
* http://gulliver.eu.org/calendrier:2019:02:09

Ideas

* visualize opensensemap's sensors
* generic 3d browser




## PYTHON ##

Compare performance to python and uPy

* https://github.com/mozilla-iot/webthing-python
* https://pypi.org/project/webthing/
* https://github.com/mozilla-iot/webthing-upy


## DOCKER COMPOSE ##

Or if using docker-compose:

```
docker-compose --verbose run start/board/artik530

Recreating webthingnode_web_1
Attaching to webthingnode_web_1
web_1  | log: Loading platform: artik710
web_1  | Usage:
web_1  | /usr/bin/iotjs example/platform/index.js [port]
web_1  | Try:
web_1  | curl -H "Accept: application/json" http://localhost:8888
web_1  |
web_1  | log: SW404 ready:null
web_1  | log: SW403 ready:null
web_1  | log: gpio: RedLed: ready? (null expected): null
web_1  | log: gpio: BlueLed: ready? (null expected): null
web_1  | log: gpio: SW404: update: true
(...)
web_1  | log: gpio: BlueLed: writing: true
(...)
(... user hit Ctrl+C ...)
Gracefully stopping... (press Ctrl+C again to force)
Stopping webthingnode_web_1 ...
Stopping webthingnode_web_1 ... done
```

## WINDOWS ##

* Use docker on windows or try WSL:
  * https://docs.microsoft.com/en-us/windows/wsl/install-win10



## ADAPTER ##

* https://github.com/xoseperez/espurna/issues/1506 (Open)
* https://github.com/xoseperez/espurna/wiki/RESTAPI



## MISC ##

* https://gitlab.com/webthings/all-webthings/tree/master/webthings/system-resources

