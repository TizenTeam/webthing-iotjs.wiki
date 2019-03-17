# XR (VR/AR) #


## WORK IN PROGRESS ##

As a proof of concept, webthing-webapp can be also declined to use 3D widgets and provide immersive web experience:

* https://hacks.mozilla.org/2019/03/connecting-real-things-to-virtual-worlds-using-web/
* https://social.samsunginter.net/@rzr/101564201618024415

Special thanks to Fabien, for A-Frame PoC:

* https://fabien.benetou.fr/Events/WoTWebXRGulliverFebruary2019


Work is still in progress at:

* https://github.com/SamsungInternet/webthings-webapp/tree/aframe/master


Usage:

* https://is.gd/wotxr ([[WebApp]])
* https://is.gd/webxr (doc page)


Automated login:

```sh
gw_url="https://sosg.mozilla-iot.org"
token="eyJhbGciOiJFUzI1NiIsInR5cCI6IkpXVCIsImtpZCI6Ijg1NWEyYWVjLWI2NTMtNDQ3Mi04MDllLTQyNGI4ZTk1NjQyMiJ9.eyJjbGllbnRfaWQiOiJsb2NhbC10b2tlbiIsInJvbGUiOiJhY2Nlc3NfdG9rZW4iLCJzY29wZSI6Ii90aGluZ3M6cmVhZHdyaXRlIiwiaWF0IjoxNTUyNzM5MzQ4LCJpc3MiOiJodHRwczovL3Nvc2cubW96aWxsYS1pb3Qub3JnIn0.JLgc7Gd5R5IvG5AHdQb1zBG311sOyGjT4bPlqPUYma1IPaxDJYCJQvfurqkNVd2l7MtLP7IGZlBdN7B3pDLzMA"
base_url="https://webthings-webapp.samsunginter.net/"
base_url="${base_url}/login.html"
url="$base_url#?url=${gw_url}&token=${token}"

# On GNU/Linux:
xdg-open "$url"

# With exokit:
mldb launch com.webmr.exokit -v "ARGS=node --experimental-worker . ${url}"

#git clone ... 
base_url="file://$PWD//"
base_url="${base_url}/login.html"
url="$base_url#?url=${gw_url}&token=${token}"

# On GNU/Linux
xdg-open "$url"

# With exokit:
mldb launch com.webmr.exokit -v "ARGS=node --experimental-worker . ${url}"

```



## DEMO ##

* https://is.gd/wotxr
* https://webthings-webapp.samsunginter.net/
* https://webthings-webapp.samsunginter.net/00index.html
* https://is.gd/webxr
* http://samsunginter.net/color-sensor-js/


## WEBAPP ##

[![webthings-webapp-aframe](https://cf.mastohost.com/v1/AUTH_91eb37814936490c95da7b85993cc2ff/socialsamsunginternet/media_attachments/files/000/007/588/original/3be48d764712ab7e.png)](https://social.samsunginter.net/@rzr/101742800300601130# "webthings-webapp-aframe")

More details on [[WebApp]] page


## TODO ##

How to clean cache of sVRbrowser ?

* Settings app/ Force stop ...
* https://refreshyourcache.com/en/cache-test/
* https://videos.support.samsung.com/detail/video/5689392646001

## XR ##

More hints to come at:

* https://github.com/rzr/webthing-iotjs/wiki/WebApp
* https://github.com/caseyyee/aframe-ui-widgets/pull/17
* https://github.com/caseyyee/aframe-ui-widgets
* https://aframe.io/docs/0.2.0/components/cursor.html
* https://github.com/mayognaise/aframe-mouse-cursor-component
* https://github.com/wmurphyrd/aframe-super-hands-component
* https://wmurphyrd.github.io/aframe-super-hands-component/examples/mouse/# Laser
* https://github.com/etiennepinchon/aframe-material# Widgets
  * https://etiennepinchon.github.io/aframe-material/
  
## MISC ##

Demos:

* https://social.samsunginter.net/@rzr/101564201618024415
* https://glitch.com/~gulliver-webxr-iot
* http://gulliver.eu.org/calendrier:2019:02:09

Ideas:

* visualize opensensemap's sensors
* generic 3d browser


Log:

* https://github.com/supermedium/superframe/tree/master/components/log/

Controller:

* https://aframe.io/docs/0.9.0/introduction/interactions-and-controllers.html
* https://aframe.io/docs/0.9.0/components/laser-controls.html
* https://github.com/aframevr/aframe/blob/master/docs/components/laser-controls.md
* https://github.com/aframevr/aframe/blob/master/docs/components/gearvr-controls.md
* https://supermedium.com/superframe/components/thumb-controls/
* https://github.com/supermedium/superframe/tree/master/components/thumb-controls
* https://github.com/aframevr/aframe/blob/master/docs/components/tracked-controls.md
* https://stackoverflow.com/questions/48198657/handling-gearvr-controller-events-in-aframe
* https://github.com/caseyyee/aframe-ui-widgets/issues/11# Controller
* https://aframe.io/docs/0.7.0/guides/building-a-basic-scene.html
* https://github.com/wmurphyrd/aframe-super-hands-component
* https://github.com/aframevr/aframe/blob/master/docs/components/cursor.md#
* https://github.com/aframevr/aframe/issues/3524# Events
* https://citrine-forgery.glitch.me/# Log Events
  * https://glitch.com/edit/#!/citrine-forgery?path=index.html:17:0

Links:

* https://proxy-controls.donmccurdy.com/#/
* https://github.com/ianpetrarca/webvr_boilerplate
* https://www.laval-virtual.com/schedule-2019/#
* https://app.swapcard.com/widget/event/laval-virtual/planning/UGxhbm5pbmdfNTI0ODM%3D
* http://www.vorlonjs.io/
* https://codepen.io/utopiah/full/wOJgMW
* https://github.com/webmixedreality/exokit#readme
* https://github.com/aframevr/aframe/blob/master/docs/introduction/interactions-and-controllers.md
* https://www.samsung.com/uk/mobile-accessories/gear-vr-controller/#
* https://github.com/Samsung/TAU#
* http://ngokevin.com/blog/aframe-component/
* https://aframe.io/examples/showcase/supercraft/
* https://deadpan-tuba.glitch.me/aframe.html
* https://glitch.com/edit/#!/airy-language?path=index.html:51:0
* http://192.168.1.12/~philippe/tmp/local/home/philippe/var/cache/url/git/ssh/github.com/rzr/webthings-webapp/src/webthings-webapp/sandbox/rzr/aframe/master/00index.html




## LICENSE ##

* https://creativecommons.org/licenses/by-sa/4.0/
* URL: https://github.com/rzr/webthing-iotjs/wiki/XR
