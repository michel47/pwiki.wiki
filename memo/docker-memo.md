
# wetty on docker:
docker run --rm -p 3000:3000 wettyoss/wetty --ssh-host=127.0.0.1
# see [1](https://github.com/butlerx/wetty)

# running a netlify build w/i docker
# see [1](https://github.com/netlify/build-image#running-locally)
cd /tmp; rm -rf tnet-test; git clone /media/$USER/4TB/repos/hologit.gq/websites/xn--tnt-dsb.ml/.git tnet-test && cd tnet-test
top=$(git rev-parse --show-toplevel)
echo /opt/build-bin/build sh -x build.sh
cd cloned/netlify-build-image; ./test-tools/start-image.sh $top bash

# saving container into image
label=
DOCKER_CONTAINER=mydocker
DOCKER_REPO=drit
docker commit $DOCKER_CONTAINER $DOCKER_REPO/$DOCKER_IMAGE:$label
docker save $DOCKER_REPO/$DOCKER_IMAGE:$label | gzip > $DOCKER_IMAGE.tar.gz
gzip -c $DOCKER_IMAGE.tar.gz | docker load

# docker save $DOCKER_IMAGE:$label | gzip | pv | ssh root@203.0.113.1 'gunzip | docker load'


# docker view mounted volumes
docker inspect -f "{{ .Mounts }}" ipfs-node 
# docker ip address
docker inspect -f "{{range .NetworkSettings.Networks}}{{.IPAddress}}{{end}}" gitea_web_1
# docker network subnet
docker network inspect -f '{{range .IPAM.Config}}{{.Subnet}}{{end}}' gitea_default
# all IPs w/i a docker hive
docker network inspect -f \
'{{json .Containers}}' gitea_default | \
jq '.[] | .Name + ":" + .IPv4Address'
docker exec gitea_web_1 cat /etc/hosts
docker exec 1e6f278dfeb2 ping 1e6f278dfeb
docker exec -it gitea_web_1 ifconfig eth0
# docker ports 
docker port gitea_web_1
docker ps -f "table {{.ID}}\t{{.Names}}" gitea_web_1


# install on older ubuntu
docker run -it --name ubuntu ubuntu sh


# ipfs on docker 
export IPFS_PATH=$HOME/.../ipfs/repo/docker
if [ ! -d $IPFS_PATH ]; then
 mkdir -p $IPFS_PATH
fi
cd $IPFS_PATH
ipfs init -a rsa -b 2048
eval $(randport.sh | eyml)
echo swarm_port: $swarm_port
docker stop ipfs-node
docker rm ipfs-node
docker run -it --name ipfs-node -v $IPFS_PATH:/data/ipfs -p $swarm_port:$swarm_port -p $api_port:$api_port -p 127.0.0.1:$gw_port:$gw_port ipfs/go-ipfs:latest
docker run -it --name ipfs-node -v $IPFS_PATH:/data/ipfs -p $swarm_port:4001 -p $api_port:5001 -p 127.0.0.1:$gw_port:8080 ipfs/go-ipfs:latest
docker run -it --name ipfs-node -v $IPFS_PATH:/data/ipfs -p 4001:$swarm_port -p 5001:$api_port -p 127.0.0.1:8080:$gw_port ipfs/go-ipfs:latest
docker run -it --name ipfs-node -v $IPFS_PATH:/data/ipfs -p 4001:4001 -p 5001:5001 -p 127.0.0.1:8080:8080 ipfs/go-ipfs:latest daemon


cid=$(docker run -d --name ipfs-node \
  -v $IPFS_PATH:/data/ipfs \
  -p 8080:$gw_port -p 4001:$swarm_port -p 127.0.0.1:5001:$api_port \
  ipfs/go-ipfs:latest daemon) && echo cid: $cid

docker exec $cid ipfs shutdown
docker start ipfs-node 
docker ps -f name=ipfs
docker exec ipfs-node ipfs config Identity.PeerID

docker exec $cid ipfs swarm peers
docker exec $cid ipfs swarm peers

docker run -it --name ipfs-node -P ipfs/go-ipfs id

# gitlab docker
sudo docker run ruby:2.6

# xeyes
docker run --rm -it --net=host -e DISPLAY -v $HOME/.Xauthority:/root/.Xauthority fr3nd/xeyes

# seach in a particular set of files
locate -b IPMS.pm IPFS.pm | grep -v -e 'undo' -e 'swap' > /tmp/list-$$.lof; ack --files-from=/tmp/list-$$.lof 'ua->post.*orm'
# rebuild jekyll from git-toplevel
gnome-terminal -- sh -c "cd $(git rev-parse --show-toplevel) && jekyll build --watch"

docker run --rm --volume="$PWD:/srv/jekyll" -it jekyll/minimal jekyll build

