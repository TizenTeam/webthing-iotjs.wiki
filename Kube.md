# KUBE #


## KUBERNETES/ KADMIN ##

[![kubernetes](
https://cf.mastohost.com/v1/AUTH_91eb37814936490c95da7b85993cc2ff/socialsamsunginternet/media_attachments/files/000/016/362/small/f9cdea71d2a9b073.png
)](
https://social.samsunginter.net/@rzr/102468318322846331#
"#kubernetes")


## MICROK8S ##

Some notes for runing in single node cluster:

```sh
project="webthing-iotjs"
org="rzrfreefr"
image="${org}/${project}:latest"
kubectl=microk8s.kubectl

sudo apt-get install snapd curl
sudo snap install microk8s --classic --channel=1.14/stable

$kubectl cluster-info
$kubectl get services
microk8s.enable dns

$kubectl run "${project}" --image="${image}"
pod=$($kubectl get all --all-namespaces \
  | grep -o "pod/${project}.*" | cut -d/ -f2 | awk '{ print $1}' \
  || echo failure)

# Wait until ready
$kubectl describe pod "$pod"  | grep 'Status:             Running' 
ip=$(microk8s.kubectl describe pod "$pod" | grep 'IP:' | awk '{ print $2 }')
curl http://$ip:8888
#| [{"name":"My Lamp"," ...

sudo snap remove microk8s
```

## K3S ##

```sh
project="webthing-iotjs"
org="rzrfreefr"
image="${org}/${project}:latest"
kubectl="sudo kubectl"

curl -sfL https://get.k3s.io | sh -
sudo snap remove microk8s
sudo systemctl restart k3s.service
sudo systemctl status k3s.service


$kubectl get nodes
#| ...   Ready    master   51s   v1.14.4-k3s.1

$kubectl run "${project}" --image="${image}"

pod=$($kubectl get all --all-namespaces \
  | grep -o "pod/${project}.*" | cut -d/ -f2 | awk '{ print $1}' \
  || echo failure) && echo pod="$pod"
$kubectl describe pod "$pod"  | grep 'Status:             Running' 
ip=$($kubectl describe pod "$pod" | grep 'IP:' | awk '{ print $2 }') && echo "ip=${ip}"

curl http://$ip:8888
#| [{"name":"My Lamp"," ...

sudo grep server /etc/rancher/k3s/k3s.yaml
#| server: https://localhost:6443

curl -k -i https://localhost:6443
#| HTTP/1.1 401 Unauthorized
#| Content-Type: application/json
#| Www-Authenticate: Basic realm="kubernetes-master"

# token=$(sudo cat /var/lib/rancher/k3s/server/node-token)
# curl -sfL https://get.k3s.io | K3S_URL=https://myserver:6443 K3S_TOKEN=${token} sh -
```


## LICENSE: CC-BY-SA-4.0  ##

* <https://creativecommons.org/licenses/by-sa/4.0/>
* URL: <https://github.com/rzr/webthing-iotjs/wiki/Docker>
