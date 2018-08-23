# SOCIAL WEB OF THING #

## INTRODUCTION: ##

There is no doubt that the Web became a platform of choice for online social interactions,
but it can be also used in IoT context (see [[Concept]]).

To mininmize privacy concerns, the open web prefers
decentralized technology or services operators.

W3C published a "Activity Pub" specification, it was then implemented into Mastodon FLOSS
(also GNUsocial, StatusNet ...).


## DEMO: ##

[![web-of-things-agriculture-20180712rzr.webm](https://s-opensource.org/wp-content/uploads/2018/07/web-of-things-agriculture-20180712rzr.gif)](https://player.vimeo.com/video/279677314#web-of-things-agriculture-20180712rzr.webm "Video Demo")
* https://player.vimeo.com/video/279677314#web-of-things-agriculture-20180712rzr.webm

Following chapters are explaining this "Social IoT" case,
and how to replicate the "notification" service, here demonstrated as proof of [[Concept]].

Note, in longer term it could make sense to ship this feature into [[Gateway]] as adapter.


## MASTODON-LITE: ##

Originally when I discovered IoT.js's https module,
I made a simple command line client to post to the Mastodon social network:

* https://github.com/rzr/mastodon-lite
* https://joinmastodon.org/
* https://en.wikipedia.org/wiki/Mastodon_(software)


### USING MASTODON-LITE WITH NODE: ###

Since It's also compatible with node, let's try the module published in NPM repo:

* https://www.npmjs.com/package/mastodon-lite

It can be added using npm tool:

```sh
ls package.json || npm init
npm install mastodon-lite
cd node_modules/mastodon-lite && npm test
# error: TODO: edit configuration file ~/.mastodon-lite.json

```

Then update the template file with your credentientials:

```js
.mastodon-lite.json 
{
  "access_token": "[TODO: Update with app token at https://mastodon.social/settings/applications]",
  "host": "mastodon.social",
  "port": 443,
  "api": "/api/v1",
  "rejectUnauthorized": false
}
```

Run again it will list online activities

run it  message as arg it will post posted like:

```js
npm test 'https://www.npmjs.com/package/mastodon-lite# #WebOfThings #MastodonLite can be used for #SocialIoT use case'
```

Message will be then visible to public (and followers notified)

* https://mastodon.social/@tizenhelper/100600584825546990

For more info, related infos on how to use and setup account:

* https://github.com/rzr/mastodon-lite


Note, If you want to use earlier GNU social instance
it should work same or easy to adapt.


#### USING MASTODON-LITE WITH IOTJS: ####

To run it using iotjs (or even [[TizenRt]]) it's the very same just change the 1st command from node to iots.

Then it's also easy to implement thing that post generic messages to the social media:

* https://github.com/TizenTeam/webthing-node/blob/sandbox/rzr/devel/artik/master/example/mastodon-thing.js

It works either with iotjs or node, and just broadcast a generic "value' to public:

And hardcoded some strings "Smart Orchid" notification service

* https://github.com/rzr/webthing-node/tree/sandbox/rzr/devel/demo/master

Message was posted to:

* https://mastodon.social/@tizenhelper/100360825080018419


For reference following developement branch was deployed 
on a RaspberryPI3 (same as [[Gateway]] or other host)


```sh
project='webthing-node'
url=https://github.com/tizenteam/$project#TODO'
branch='sandbox/tizenteam/devel/demo/master'
mkdir ~/mozilla-iot/
git clone --recursive --depth 1 -b "$branch" "$url" ; cd "$project"
```

Then just update credentials file: ~/mozilla-iot/webthing-node/.mastodon-lite (or in ~/)
