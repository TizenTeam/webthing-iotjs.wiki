# WEBAPP #

Mozilla's IoT [[Gateway]] is providing a UI (using SVG widgets),
it's pretty usable on any modern devices,
but nothing prevent to create other webapps to control webthings.


## WEBTHINGS-WEBAPP: ##

Users can also install and use a standalone webapp (disconnected from the internet),
check repo's README for up to date info:

* https://github.com/rzr/webthings-webapp
* https://s-opensource.org/2018/06/21/webthing-iotjs/


### TIZEN:MOBILE ###

Originally designed as Tizen app (wgt) using Tizen Advanced UI Framework (TAU)

It was tested on Tizen:5 on TM1,
WiFi needs to be enabled again, 
it's not trivial but I shared some hints on Tizen's wiki:

* https://wiki.tizen.org/TM1#tizen-5

Some patches are still under review:

* https://review.tizen.org/gerrit/#/c/181349/

Earlier Tizen's version might not work because mozilla's gateway UI
is expecting recent browsers.

* https://bugs.tizen.org/browse/TRE-1963

Technically, 
While online app can rely on Oauth flow, for locally loaded pages
it will not work due to security restrictions, so some fallack options can be used:

* Parse token page using a XPATH query
* Use postmesages (Status: under review):
  * https://github.com/mozilla-iot/gateway/pull/1149


[![webthing-esp8266-webapp-20180602rzr](https://i.vimeocdn.com/video/704744529.jpg)](https://vimeo.com/273037442#webthing-esp8266-webapp-20180602rzr "webthing-esp8266-webapp-20180602rzr")


### PROGRESSIVE WEB APPLICATION: (PWA) ###

Then the application was then "ported" to Android using Progressive Web App (PWA)
for Samsung Internet browser, just open those links:

* https://tizenteam.github.io/
* https://tizenteam.github.io/webthings-webapp/

Since PWA was supported in Tizen, so
I should worth a try on updated version.

Used repository:

* https://github.com/rzr/webthings-webapp
* https://github.com/tizenteam/webthings-webapp


[![webthing-webapp-pwa-20180629rzr](https://i.vimeocdn.com/video/710493435.jpg)](https://player.vimeo.com/video/277663462 "webthing-webapp-pwa-20180629rzr")

[![screenshot](https://raw.githubusercontent.com/rzr/webthings-webapp/master/docs/screenshot.png)](https://player.vimeo.com/video/285833060#webthings-samsung-internet-20180629rzr "webthings-samsung-internet-20180629rzr")


## GATEWAY ##

It should be configured to allow third party application:

```
app_url="https://$username.mozilla-iot.org/"
token_name="$username.mozilla-iot.org"
secrect="$token_name"

tail /home/pi/mozilla-iot/gateway/src/models/oauthclients.ts

// (...)

oauthClients.register(
  new ClientRegistry(new URL('$appurl'),
                     '$tokenname',
                     'WebApp Token Service',
                     '$secret',
                     '/things:readwrite'));

export default oauthClients;
```

For example:

* https://webthings-webapp.samsunginter.net
* https://tizenteam.github.io

Resources:

* https://github.com/mozilla-iot/wiki/wiki/Running-OAuth-Locally


### XR ###

As a proof of concept, webthing-webapp can be also declined to use 3D widgets and provide immersive web experience:

* https://social.samsunginter.net/@rzr/101564201618024415

Work is still in progress at:

* https://github.com/SamsungInternet/webthings-webapp/tree/aframe/master

More hints to come at:

* https://github.com/rzr/webthing-iotjs/wiki/WebApp
* https://github.com/caseyyee/aframe-ui-widgets/pull/17
* https://github.com/caseyyee/aframe-ui-widgets
* https://github.com/wmurphyrd/aframe-super-hands-component


## NOTES ##

Apply this patch for passing token when application is loaded from filesystem (file:// scheme)

```sh
curl https://github.com/TizenTeam/gateway/commit/a0fbcdcc7a62d23d7b3430d4e8d5007a0d71133e.patch | patch -p1
#| patching file src/views/local-token-service.handlebars
```

* https://github.com/mozilla-iot/gateway/pull/1149# (Open)


## RESOURCES: ##

* https://s-opensource.org/2018/06/21/webthing-iotjs/


## LICENSE ##

* https://creativecommons.org/licenses/by-sa/4.0/
* URL: https://github.com/rzr/webthing-iotjs/wiki/WebApp
