# MOZILLA IOT GATEWAY #

## PREREQUISITE: SETUP MOZILLA IOT GATEWAY ##

Since Mozilla Gateway 0.5 has been just released,
so it should be easy to install on RaspberryPi.

* TODO: There is bug in current (or all previous) release 
  with several properties of same type,
  so the gateway should be rebuild until my patch is merged:

  * https://github.com/mozilla-iot/gateway/issues/1148
  * https://github.com/mozilla-iot/gateway/pull/1249
  * https://github.com/tizenteam/gateway

Once installed, you can check by installing "virtual-adapter" as explained before:

* https://s-opensource.org/2018/04/25/mozilla-iot-generic-sensors/

![virtual-things](https://s-opensource.org/wp-content/uploads/2018/04/virtual-things-1024x795.png)


### MOZILLA IOT GATEWAY ON RASPBERRYPI (RASPBIAN): ###

Just install released image on RaspberryPi 2 or 3,


### MOZILLA IOT GATEWAY ON GNU/LINUX: ###


* TODO: document


### MOZILLA IOT GATEWAY ON DOCKER: ###

While developing I made my own docker file:

* [Dockerfile](../Dockerfile)

Usage is straightfoward, install docker and run from source


```bash
sudo=sudo # unless docker properly configured
project="webthing-node"
url="https://github.com/tizenteam/${project}"
branch="sandbox/rzr/devel/artik/master"
git clone --recursive --depth 1 -b "$branch" "$url" ; cd "$project"
image="debian:latest"
sed -e "s|^FROM .*|FROM $image|g" -i Dockerfile
time $sudo docker-compose up
```

On benefit of having docker files in sources, 
is that project can be built on reference OS,
and be deployed on any as long as docker is supported.

For deeper integration, maybe you should try out 
upstream's docker images:

* https://hub.docker.com/r/mozillaiot/gateway/
* https://github.com/mozilla-iot/gateway-docker


* TODO: image is currently broken, I have upstreamed fixes
  * https://github.com/mozilla-iot/gateway-docker/pull/9


```shell
etcdir=/home/node/.mozilla-iot
datadir=/tmp/$etcdir
sudo docker run \
    -d \
    --rm \
    -v $datadir:$etcdir \
    --net=host \
    --name mozilla-iot-gateway \
    mozillaiot/gateway:arm
```

So rebuild from my branch:

```
sudo="sudo"
project="gateway-docker"
url="https://github.com/tizenteam/gateway-docker"
branch="master"
git clone --recursive --depth 1 -b "$branch" "$url" ; cd "$project"
time $sudo docker-compose up
```


* http://artik.local:8080
* TODO check and confirm it is working as explained


### MOZILLA IOT GATEWAY ON ARTIK710 (TODO) ###

* TODO: This part is not ready consider to run on regular desktop or reference hardware (RasPi)

ARTIK 5,7 or even 10 should be able to support Mozilla-IoT's gateway
which was originally targeting RaspberryPi as reference platform and thus Raspbian OS.

My <a href='https://www.artik.io/modules/artik-710/'>ARTIK710</a> was shipped on Fedora-24 
(
<a href='https://s-opensource.org/2017/11/29/building-iotivity-arm-artik-devices/'>
the same OS I build IoTivity 1.3.1 package for
</a>
)

I have myself managed to make the gateway running ARTIK7 on fedora 24, with nvm node10
because node LTS failed to run, so I upgraded it and rebuild some adapters.

A couple of fixes were needed and are already upstreamed <a href='https://github.com/mozilla-iot/gateway/pull/1206'>hardcoded path or environment issues</a>, but didn't land in latest release 0.5.0.

Build step can be a bit intensive,
because some packages like sqlite3 
are only distributed as source 


* TODO: fix sqlite on node10
  * https://github.com/mapbox/node-sqlite3/issues/994
  * https://github.com/TizenTeam/node-sqlite3
  * https://github.com/mapbox/node-sqlite3/issues/418
  * https://github.com/mapbox/node-sqlite3/pull/1028
  * https://dl.bintray.com/rzr/devel/
  
I think that latest ARTIK images switched to Ubuntu,
so I will be even easier to migrate from Raspbian as both are debian based.

* https://github.com/TizenTeam/gateway/tree/sandbox/rzr/devel/artik/master

Optionally, If you have the interposer board you can also try out 
the generic sensor adapter ARM binaries should work too:

* https://s-opensource.org/2018/04/25/mozilla-iot-generic-sensors/

* TODO: build a docker image on device:

    timer $sudo docker build https://github.com/tizenteam/gateway-docker.git#master
    time $sudo docker-compose up
    + npm install yarn
    Illegal instruction (core dumped)


More info about this device:

* https://www.artik.io/


### MOZILLA IOT ON OTHERS: ###

I can share more hints later, just ask, tell me more on your setup.


## LICENSE ##

* https://creativecommons.org/licenses/by-sa/4.0/
