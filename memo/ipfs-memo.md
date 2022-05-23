# IPFS commands
```sh
# vim: nospell

# filing ...
env IPFS_PATH=$HOME/.../ipfs/usb/FILED ipfs add -w $file

# garbage collection:
ipfs repo gc | tee -a $HOME/etc/mutables/gc.log
ipfs repo gc --stream-errors  | tee -a $HOME/etc/mutables/gc-errors.log

# (re)compress CIQ list
gzip -cd -k $HOME/.../ipfs/CIQ.loh.gz | cat CIQ.loh - | perl -S uniq.pl | gzip -c > CIQ.loh.gz~



# _dnslink's IPNS key for websites (/ipns/$webkey)
ipfs key list -l --ipns-base b58mh | grep KAG2
webkey=$(ipfs key list -l --ipns-base=b58mh | grep -w websites | cut -d' ' -f1)
# note a copy is name in mfs:/public/www

# swarm connect to OVH server
ipfs swarm connect /ip4/212.129.2.151/tcp/24001/ws/p2p/Qmd2iHMauVknbzZ7HFer7yNfStR4gLY1DSiih8kjquPzWV

# remote pinning (minty)
PINNING_SERVICE_KEY="$(get_jwt.sh nft-storage_api_keys)"
PINNING_SERVICE_NAME="nft"
PINNING_SERVICE_ENDPOINT="https://nft.storage/api"
ipfs pin remote service add $PINNING_SERVICE_NAME $PINNING_SERVICE_ENDPOINT $PINNING_SERVICE_KEY
ipfs pin remote service ls --stat

PINNING_SERVICE_KEY="$(get_jwt.sh pinata_api_keys)"
PINNING_SERVICE_NAME="pinata"
PINNING_SERVICE_ENDPOINT="https://api.pinata.cloud/psa"
ipfs pin remote service add $PINNING_SERVICE_NAME $PINNING_SERVICE_ENDPOINT $PINNING_SERVICE_KEY
ipfs pin remote service ls --stat

echo "uri:keybase:michelc" | ipfs add --cid-base base58btc --raw-leaves --hash sha3-224


# naming a file w/in wrapper
qm=$(ipfs add $1 -Q)
ipfs object patch add-link QmUNLLsPACCz1vLxQVkXqqLX5R1X345qqfHbsf67hvA3Nn index.html $qm

ls -1 ~/.../ipfs/*/*/keystore | grep -v -e ':' -e '^$' | tee keys.ls | key_name.pl

locate keystore -A key_ | perl -S key_name.pl | perl -S uniq.pl

# finding out peerids
locate -e -r /config$ | is -fr | grep -v undo | ack '"PeerID":' --files-from=- | tee -a ~/.cache/mutables/peerids.list
perl -S uniq.pl ~/.cache/mutables/peerids.list | dee -q ~/.cache/mutables/peerids.list
locate -e -r /config$ | is -fr | grep -v undo | ack '"PrivKey":' --files-from=- | tee /keybase/private/michelc/ipfs/privkey_inventory.sec

peerkey=QmZV2jsMziXwrsZx5fJ6LFXDLCSyP7oUdfjXdHSLbLXxKJ
locate -e -r /config$ | is -fr | grep -v undo | ack "$peerkey" --shell --files-from=-

peerid=12D3KooWDbEtrHzozcEbpaPE3gySj8QBib1EpkG4mMrdLLqer81A;
locate -e -r /config$ | is -fr | grep -v undo | ack "$peerid" --shell --files-from=-
peerid=QmNzufyrKrzzL3eqNKe6iuDV875SN1Egn2PkKeWxtpNeTk
locate -e -r /config$ | is -fr | grep -v undo | ack "$peerid" --shell --files-from=-

locate -e -r /config$ | is -fr | grep -v undo | ack "PeerID" --files-from=- | grep $peerid 
locate -e -r /config~.*$ | is -fr | grep -v undo | ack "PeerID" --files-from=-

# wikipedia-on-ipfs:
echo CAUSIP//////////////////////////////////////////KCIwgAI= | base64 -d | xxd


# gwport:
gwport=$(ipfs config Addresses.Gateway | cut -d'/' -f 5)
gwport=$(cat $IPFS_PATH/config | json_xs -t string -e '$_ = (split("/",$_->{Addresses}{Gateway}))[-1];')

# prune an IPFS repository
env IPFS_PATH=~/.../ipfs/usb/DUST perl -S prunerepo.pl 2G
env IPFS_PATH=~/.../ipfs/usb/RAND perl -S prunerepo.pl 5G

env IPFS_PATH=. perl -S prunerepo.pl 15G
env IPFS_PATH=4TB perl -S prunerepo.pl 5G
env IPFS_PATH=/media/michelc/4TB/IPFS/INFINITE perl -S prunerepo.pl 50G

# gateway checker:
xdg-open https://ipfs.github.io/public-gateway-checker/
ipfs dht findprovs /ipfs/Qmaisz6NMhDB51cCvNWa1GMS7LU1pAxdF4Ld6Ft9kZEP2a

# null object
ipfs object new
ipfs dht findprovs BCIQOHMGEIKMPYHAUTL57JSEZN64SIJ5OIHSGJG4TJSSJLGI3PBJLQVI
ipfs dht findprovs QmdfTbBqBPQ7VNxZEYEj14VmRuZBkqFbiwReogJgS1zR1n
echo -n '' | ipfs add -n
ipfs dht findprovs QmbFMke1KXqnYyBBWxB74N4c5SBnJMVAiMNRcGu6x1AwQH
echo '{"data":"CAE="}' | ipfs dag put --format=protobuf 
ipfs dht findprovs QmUNLLsPACCz1vLxQVkXqqLX5R1X345qqfHbsf67hvA3Nn
ipfs dht findprovs kMUFV4BHL96KDCWJ5R09M36FZ75GDZL6M1DSMFD58W6FWXLMNQ57Z
ipfs dht findprovs BCIQFTFEEHEDF6KLBT32BFAGLXEZL4UWFNWM4LFTLMXQBCERZ6CMLX3Y





# get list of IPFS keys via curl
curl -X POST -s http://127.0.0.1:5001/api/v0/key/list | json_xs -t yaml
# upload a file on a writable gateway :
curl -i -X PUT http://127.0.0.1:8080/ipfs/QmUNLLsPACCz1vLxQVkXqqLX5R1X345qqfHbsf67hvA3Nn/file.txt -d @file.txt

# truth : QmR6cckZ4DN9Q62DPtNyt6DCJBTC8oNNa8Zn8gpW5FNqBj
url=$(cat /bin/true | xxd | nc termbin.com 9999) && echo $url
ipfs add $url
ipfs add https://termbin.com/bhbk
ipfs cat QmR6cckZ4DN9Q62DPtNyt6DCJBTC8oNNa8Zn8gpW5FNqBj | xxd -r | openssl sha256 -r
cat /bin/true | openssl sha256 -r

#
ipfs add https://cdn.statically.io/og/theme=dark/Genesis.png
ipfs add https://cdn.statically.io/img/www.gc-bank.org/favicon.png

# initialize w/ random port
ipfs init --profile=randomports
ipfs init -a rsa -b 2048

symb=mykey
ipfs key gen -t rsa -s 3072 $symb

ipfs swarm addrs local --id

locate showdown. | xargs -L 1 ipfs add -Q --ignore=clear.txt --ignore-rules-path=.ipfsignore


$HOME/ipfs/ipfs-update versions | head -3
# adding media to ipfs (jpg,mp3)
options='--nocopy'
env IPFS_PATH=$HOME/.../ipfs/usb/IMAGES ipfs add $option --raw-leaves --trickle --chunker size-1048576 -w --hash sha1 --cid-base base58btc  *.jpg | perl -S stamped.pl | tee -a stamped.log
env IPFS_PATY=$HOME/.../ipfs/usb/AUDIO ipfs add --raw-leaves --trickle --chunker rabin-65536-524288-1048576 -w *.mp3 | perl -S stamped.pl | tee -a stamped.log

# add ipfs' dictionary
ipfs add -r /media/IPFS/LOSTNFOUND/essential
cd $HOME/.../ipfs/usb/ESSENCE
export IPFS_PATH=$PWD
export PATH=filestore/bin:$PATH
option='--raw-leaves'
env IPFS_PATH=$HOME/.../ipfs/usb/ESSENCE ipfs add -r --pin=false $option --cid-base base36 $HOME/.../ipfs/usb/ESSENCE/filestore | perl -S stamped.pl | tee -a stamped.log
option='--raw-leaves --nocopy'
env IPFS_PATH=$HOME/.../ipfs/usb/ESSENCE ipfs add -r --pin=true $option --cid-base base36 $HOME/.../ipfs/usb/ESSENCE/filestore | perl -S stamped.pl | tee -a stamped.log
env IPFS_PATH=$HOME/.../ipfs/usb/ESSENCE ipfs filestore verify | tee -a verified.log
perl -S uniq.pl verified.log | perl -S dee -q verified.log
mv stamped.log stamped.log~
perl -S uniq.pl stamped.log~ > stamped.log
wc -l stamped.pl

export IPFS_PATH=$HOME/.../ipfs/usb/ESSENCE
ipfs filestore dups | xargs -L 1 ipfs block rm 
env IPFS_PATH=$HOME/.../ipfs/usb/ESSENCE ipfs repo gc | tee -a filestore/removed.log
perl -S uniq.pl filestore/removed.log | perl -S dee -q filestore/removed.log
wc -l filestore/removed.log


ipfs add -Q $HOME/ipfs/.../ESSENCE/filestore/tmpl/template.sh
ipfs add -Q $HOME/ipfs/.../ESSENCE/filestore/tmpl/template.pl

# check port & repo
ipfs config Identity.PeerID
ipfs repo stat | grep Path
ipfs config Addresses.API
ipfs config Addresses.Gateway
ipfs swarm addrs local

# bitswap & providers ...
peerid=$(ipfs config Identity.PeerID) && echo "peerid: $peerid"
ipfs bitswap ledger $(ipfs config Identity.PeerID)
ipfs bitswap stat
 ipfs bitswap wantlist -p $(ipfs config Identity.PeerID)

ipfs dht findprovs -n 5 Qmexhq2sBHnXQbvyP2GfUdbnY7HCagH2Mw5vUNSBn2nxip
ipfs dht findprovs -n 5 $(ipfs resolve /ipns/docs.ipfs.io/guides/concepts/dht/index.html|sed -e 's,/ipfs/,,')

# signature : PGP fingerprint of mcombes@intel.com
email="mcombes@intel.com"
# f0DB13C3DF912C6A204988F508994184834F8D530 in mhash format : zC4i13bXBgBKUbHEJSBRyoZNXhzf
echo 0155 0014 0DB1 3C3D F912 C6A2 0498  8F50 8994 1848 34F8 D530 | xxd -r -p | mbase
# z83W7mLdZqFe323RXS1KDknNdXN41vYBh: z2EXDX5BGqJHK2bYtJRTjYV5zBLEvb
curl -s "https://pgp.key-server.io/pks/lookup?search=$email&fingerprint=on&op=index&options=mr" |\
grep pub | cut -d':' -f 2 | xxd -p -r | ipfs add -Q --hash id --cid-base base58btc | mbase -d

# Anonymous Genesis: z83W7n6CqqeJ6wKPcMSwrF4UoF9LJn5Vc: z2FGno5ZvuDZH7WzWvujqiCsGUBnEW
echo 439E 2191 06FC C48D C427  DCB8 2B06 8328 7A1D 2A03 | xxd -r -p | ipfs add -Q --hash id --cid-base base58btc
echo 0155 0014 C501 8352 9E89 AFA5 CA31  91BE 24F3 2ED2 E549 CAC4 | xxd -r -p | mbase
echo 0155 0014 4350 0EEF 20EA 6AA3 E7E5  7FCD 66D6 E408 D143 15AE | xdd -r -p | mbase
# z83W7ocGRDGGCqbAvvuAr7o8DCRuHGRBs (public keyid)
echo B0998E5007E86F2FABA9E379C8B28CA1A6B4FF2E | xxd -r -p | ipfs add -Q --hash id --cid-base base58btc
# https://pgp.mit.edu/pks/lookup?search=0xB0998E5007E86F2FABA9E379C8B28CA1A6B4FF2E&op=index


# resolve subsribed keys:
ipfs name pubsub subs | cut -c 7- | xargs -L 1 ipfs name resolve

# logger:
# levels:  debug, info, warn, error, dpanic, panic, fatal.
# subsystems: 
command blockservice ulimit bs:peermgr fsrepo mfs graphsync_network
pathresolv cmds/files stream-upgrader keystore dht/RtRefreshManager
quic-transport cmds/http tarfmt peerstore blankhost mdns node
cmds core/commands/ipns pubsub-valuestore namesys provider.queue
reprovider.simple dht bitswap_network chunk plugin/loader
bootstrap addrutil swarm2 routing/record fuse/ipns connmgr p2p-mount
remotepinning/mfs peering core:constructor flatfs metrics-prometheus
blockstore reuseport-transport autonat relay cmds/cli pin
core/commands/cmdenv corerepo socket-activation bs:sess cmd/ipfs
eventlog net/identify p2p-config providers core/server nat autorelay
diversityFilter ipns badger fuse/ipfs tcp-tpt basichost routedhost bitswap
lock gc ping pubsub dht.pb table bs:sprmgr graphsync mount core coreunix
core/commands discovery filestore p2pnode ipns-repub test-logger secio
mplex engine provider.simple pinning-service-http-client

export IPFS_LOGGING=debug
ipfs log level -- all fatal
ipfs log level -- addrutil fatal
ipfs log level -- pubsub fatal
ipfs log level -- swarm2 fatal
ipfs log level -- engine fatal
ipfs log level -- bitswap_network fatal

ipfs log level -- core debug


ipfs log level -- all fatal
ipfs log level -- cmds/http debug

#ipfs log level -- sum critical
ipfs log level -- sum info


# CAREP on keybase (https://keybase.pub/michelc/repo/carep/filestore/README.html)
env IPFS_PATH=/run/user/1000/keybase/kbfs/public/$USER/repo/carep ipfs daemon
[dat2png pl](dat2png.pl) -o out.png file.dat
of=out.png
env IPFS_PATH=/run/user/1000/keybase/kbfs/public/$USER/repo/carep ipfs add -Q --pin=false -w --raw-leaves --trickle --chunker size-1048576 --hash sha1 --cid-base base58btc $of
# extract data from carep.png :
cat $of | convert png:- ppm:- | tail +4 | xxd

# testing server \
ipfs cat /ipfs/v05AG04BJCLP7CPBI41KN683NDTP6MQBECS\
curl -L http://127.0.0.1:8080/ipfs/v05AG04BJCLP7CPBI41KN683NDTP6MQBECS

# monitoring ... \
top -c -S -p $(pidof ipfs)
# git on the ipfs side : \
find objects -type f -exec ipfs dag put --format=git --input-enc=zlib {} \; | tee hashes

# personal version \
~/goQuestion/src/github.com/ipfs/go-ipfs/cmd/ipfs/ipfs version\
scp -p ~/goQuestion/src/github.com/ipfs/go-ipfs/cmd/ipfs/ipfs serv01:bin/ipfs
cp -p ~/goQuestion/src/github.com/ipfs/go-ipfs/cmd/ipfs/ipfs ~/.local/bin/

$GOPATH/src/github.com/ipfs/go-ipfs/cmd/ipfs/ipfs add -w -r . --hash sha3-224 --cid-version=1 --cid-base=base32
# list ipfs repositories ... \
$HOME/bin/repo

$ipfs cid format -f="%P %b (%B)%M %d" Z6d12M1z8KGCGDmorFk5faQcQP2J49agkmckgGoiMVqc
rsync -au --remove-source-files blocks ~/.ipfs/blocks
ipfs get -o guardian.jpg /ipfs/zdj7Wic6KcJAfWz1c9o4M6kq9Lwd5BfbxkVafnrojaaGiSFxM
# bafy files : \
curl -L https://gateway.ipfs.io/ipfs/QmbWqxBEKC3P8tqsKc98xmWNzrzDtRLMiMPL8wBuTGsMnR | \
ipfs add --cid-version 0 --cid-base base32

# ready \
curl https://ipfs.blockringtm.ml/ipfs/$(echo ready | ipfs add -Q --hash ID --cid-base=base64) \
curl https://siderus.io/ipfs/$(echo ready | ipfs add -Q --hash ID --cid-base=base64)

ipfs files ls /
# peerid update ... \
ipfs files ls /.../.brings/shards; \
ipfs name publish --key=self --allow-offline /ipfs/$(ipfs files stat --hash /.../.brings)
# other ipns republishing ... \
ipfs name publish --key=share --allow-offline /ipfs/$(ipfs files stat --hash /share/$USER)
ipfs name publish --key=my /ipfs/$(ipfs files stat --hash /my)
ipfs name publish --key=www /ipfs/$(ipfs files stat --hash /www)
ipfs name publish --key=public /ipfs/$(ipfs files stat --hash /public)
ipfs name publish --key=etc /ipfs/$(ipfs files stat --hash /etc)

qm=$(ipfs add -Q --raw-leaves -w ../style.css); \
ipfs ls /ipfs/$qm/; ipfs name publish --key=style /ipfs/$qm

# QmUNLLsPACCz1vLxQVkXqqLX5R1X345qqfHbsf67hvA3Nn™
ipfs object new unixfs-dir

# Qmc5m94Gu7z62RC8waSKkZUrCCBJPyHbkpmGzEePxy2oXJ™ \
echo '' | ipfs add -Q - --cid-version=0
# 1 char website:\ 
https://bciqmymzm5m355j6t27aa2e4tcf3dru7nsy2xla3mnvckeskr4rcm6xi.cf-ipfs.com/ \
ipfs dag get /ipfs/bafyaacika4eaeeqbbimac
curl -I https://bafyaacika4eaeeqbbimac.cf-ipfs.com
echo 'Why, Hello' | ipfs add -Q - --cid-version=0
echo -n '<!DOCTYPE html>' | ipfs add -Q - --cid-version=0


# QmbFMke1KXqnYyBBWxB74N4c5SBnJMVAiMNRcGu6x1AwQH
echo -n '' | ipfs add -Q -
# Mathew M. Skeele z6CfPsNrajGLLoNHWshz5fm6JwY2HBYLAyTARUUwwhWe™ (empty file) 
name $(echo -n '' | ipfs add -Q --hash sha3-224 --cid-base=base58btc) 
ipfs object get $(echo -n ''| ipfs add -Q) --data-encoding base64 
ipfs dag get $(echo '{"Links":[]}' | ipfs object put|cut -d' ' -f2)

echo '{"Links":[]}' | ipfs object put 
#ipfs object get --data-encoding=base64 QmVopPR9Ab8fp66RJH3BC3FQW2cqRCw6P1RcahfSuwrCSA
echo '{"Data":"CAASAA=="}' | ipfs object put --datafieldenc=base64 --cid-base base58btc
echo '{"Data":"\u0008\u0002\u0012\u0000","Links":[]}' | ipfs object put 
echo "0170 0000" | xxd -r -p | mbase
echo -n '' | ipfs add -n --raw-leaves  --hash sha3-224 
echo "01551220$(echo -n | openssl sha256 | cut -d' ' -f2)" | xxd -r -p | mbase 
ipfs files stat /ipfs/$(echo "01550000" | xxd -r -p | mbase | xyml b58f)
ipfs dag get f017000080a06180008021200 # k1jwdp5mfimwo39gu80
ipfs dag get f017000080a06080218001200
ipfs dag get f017000080a06080212001800
ipfs dag get f017000060a0408021800
ipfs dag get f017000060a0408021200
ipfs dag get f017000040a020802 # ksbx1hfh4sua

# ZeWQQJYZ8pF: 
# Ladonna J. Revay z6cYNbecZSFzLjbSimKuibtdpGt7DAUMMt46aKQNdwfs™ (empty dir) 
echo '{"data":"CAE="}' | ipfs dag put --format=protobuf --hash sha3-224 --cid-base base58btc
name $(ipfs add -Q -r $WWW/web/blockringtm.gq/empty --hash sha3-224 --cid-base base58btc) || xyml fullname
ipfs add --raw-leaves --hash sha3-224 -r $WWW/web/blockringtm.gq/empty 
ipfs files stat /ipfs/z6cYNdLCyjgca6qswmT46NU9rS6UYDRfLMuGXpczGS1t/source 
ipfs files stat /ipfs/m$(echo "0170 0004 0a02 0801" | xxd -r -p | base64 | tr -d ' =') 
qmempty=b$(echo "0170 0004 0a02 0801" | xxd -r -p | base32 | tr -d ' =' | tr '[:upper:]' '[:lower:]')

qmemptyd=$(ipfs object new unixfs-dir)

# dnt discovery w/ a bafyaa hash !!!
ipfs dht findprovs -v zWftDfZh4fy51BpdgJWSLn2U6Eg1de57c2N6SShmLTHD3etpUuMEJZEh2hHhiynhA5X7nFi6K1a


# Terrence V. Astol 
qm=$(echo 'Hello, World!' | ipfs add -Q -n --hash sha3-224); 
name $qm | xyml fullname

# is_active: /ipfs/QmSX3f5QM41mJyPwaxECpNcam8XtEhTybkPm7FB71Kybgb\
echo IPFS is active | ipfs add -n -Q - --cid-version=0


# Estella I. Markakis 
name $(ipfs add -Q -n -r $WWW/web/blockringtm.gq/empty) | xyml fullname
name $(ipfs add -Q -n -r --hash sha1 $WWW/web/blockringtm.gq/empty) | xyml fullname
cat message.txt | espeak -g 4 -s 180 --stdout > message.wav;
qm=$(ipfs add -Q --raw-leaves --trickle --chunker rabin-65536-524288-1048576 -w message.wav);
echo vlc http://cloudflare-ipfs.com/ipfs/$qm/message.wav
cat message.txt | espeak -g 4 -s 160 --stdout | ffmpeg -y -i - message.mp3;
qm=$(ipfs add -Q --raw-leaves --trickle --chunker rabin-65536-524288-1048576 -w message.mp3);
echo vlc http://cloudflare-ipfs.com/ipfs/$qm/message.mp3
qm=$(cat message.txt | espeak -g 4 -s 160 --stdout | ipfs add -q --raw-leaves --trickle --chunker size-1048576);

echo vlc http://yoogle.com:8080/ipfs/$qm;
qm=$(ipfs add -Q --raw-leaves --trickle --chunker rabin-65536-524288-1048576 message.mp3);
firefox http://yoogle.com:8080/ipfs/$qm;
firefox http://siderus.io/ipfs/$qm;
firefox http://dweb.link/ipfs/$qm;
firefox http://cloudflare-ipfs.com/ipfs/$qm;
nslookup -type=NS ipfs.ga ns2.heliohost.org
ipfs config --json Experimental.UrlstoreEnabled trueipfs config --json Experimental.UrlstoreEnabled true
env IPFS_PATH=/mnt/HDD/IPFS/BACKUP ipfs add --raw-leaves --chunker rabin-65536-524288-1048576 -r .
env IPFS_PATH=/media/IPFS/IMAGES ipfs add --raw-leaves --trickle --chunker size-1048576 -w *.jpg
# vote: 
ipfs add --raw-leaves --chunker size-1048576 -w --hash blake2b-160 initiative.yml
# image on ipfs (bground) 
export IPFS_PATH=/media/IPFS/IMAGES
ipfs add --raw-leaves --trickle --chunker size-1048576 -w --hash sha1 
find $WWW -name *.png -exec ipfs add --raw-leaves  --trickle --chunker size-1048576 --hash sha1 {} \; 
find $WWW -name *.jpg -exec ipfs add --raw-leaves  --trickle --chunker size-1048576 --hash sha1 {} \; 
find . -name *.jpg -exec ipfs add --raw-leaves  --trickle --chunker size-1048576 --hash sha1 {} \;
locate -A RU/CIQ AF # PUBLIC_GATEWAYS: "/ipfs/QmNXFKyXNDMopGFrHRN9CNCg5Jy2Mroaitz9S4KkQYcKHa"
locate -A blocks/YZ/CIQ OI4 .data # HELLO: "/ipfs/QmdiPHSaVYJBkgeFfVLjy8rqb7dfqUsZcDd3EMVzcFxQt6"
locate -A MC/CIQ I67 .data # 404: /ipfs/QmXzR3p7eKVuDM58bDF4eeyoPVemQGWzLZ8NRpydhjDEHQ
locate -A YG/CIQ EP .data # page not found: /ipfs/QmTAWYwQcY9biYYDpdcMwzHjTrmMz1Gy8M4MmMok3UpHyc
locate -A 5X/CIQ J23 .data # GETTING_STARTED: "/ipfs/QmYwAPJzv5CZsnA625s3Xf2nemtYgPpHdWEz79ojWnPbdG"
locate -A RQ/CIQ GP .data # WELCOME_DOCS: "/ipfs/QmVLDAhCY3X9P2uRudKAryuQFPM5zqA3Yij1dY8FpGbL7T"
locate -A QV/CIQ OH .data # EMPTYOBJ: /ipfs/QmdfTbBqBPQ7VNxZEYEj14VmRuZBkqFbiwReogJgS1zR1n
locate -A X3/CIQ FT .data # EMPTYDIR: /ipfs/QmUNLLsPACCz1vLxQVkXqqLX5R1X345qqfHbsf67hvA3Nn
locate -A DZ/CIQ L7 .data # EMPTYFILE: /ipfs/QmbFMke1KXqnYyBBWxB74N4c5SBnJMVAiMNRcGu6x1AwQH
locate -A R2/CIQ NU .data # cat.jpg: /ipfs/Qmd286K6pohQcTKYqnS1YhWrCiS4gz7Xi34sdwMe9USZ7u
locate -A II/CIQ D4 .data # is_active: /ipfs/QmSX3f5QM41mJyPwaxECpNcam8XtEhTybkPm7FB71Kybgb
locate -A RU/CIQ AF .data # PUBLIC_GATEWAYS: "/ipfs/QmNXFKyXNDMopGFrHRN9CNCg5Jy2Mroaitz9S4KkQYcKHa"
locate -A VW/CIQ LP .data # gw_test: /ipfs/Qmaisz6NMhDB51cCvNWa1GMS7LU1pAxdF4Ld6Ft9kZEP2a
locate -A B5/CIQ DO .data # init: /ipfs/QmS4ustL54uo8FzR9455qaxZwuMiUhyvMcX9Ba8nUH4uVv (ping,readme, etc.)
locate -A JN/CIQ PH .data # ping: /ipfs/QmejvEPop4D7YUadeGqYWmZxHhLc4JBUCzJJHWMzdcMe2y (under QmS4ustL54uo8FzR9455qaxZwuMiUhyvMcX9Ba8nUH4uVv)
locate -A R3/CIQ BE .data # readme: /ipfs/QmPZ9gcCEpqKTo6aq61g2nXGUhM4iCL3ewB6LDXZCtioEB (under QmS4ustL54uo8FzR9455qaxZwuMiUhyvMcX9Ba8nUH4uVv)
locate -A 2F/CIQ IY .data # trying : /ipfs/QmXnnyufdzAWL5CqZ2RnSNgPbvCc1ALT73s6epPrRnZ1Xy
ipfs dht get  /ipns/$(ipfs key list -l| grep -w self| cut -d' ' -f 1) | xxd
locate -r /publish.sh$ | grep -v undo | ack "ipfs add" --shell --files-from=-
# starting new ipfs daemon 
sh ~/bin/wname ipfs daemon ; $HOME/goQuestion/src/github.com/ipfs/go-ipfs/cmd/ipfs/ipfs daemon
ipfs files ls /
ipfs name publish --allow-offline /ipfs/$(ipfs files stat --hash /share/$USER)
ipfs name publish --key=www /ipfs/$(ipfs files stat --hash /www)
qm=$(ipfs add -Q --raw-leaves -w ../style.css);
ipfs ls /ipfs/$qm/; ipfs name publish --key=style /ipfs/$qm
# Mathew M. Skeele z6CfPsNrajGLLoNHWshz5fm6JwY2HBYLAyTARUUwwhWe™ (empty file) 
name $(echo -n '' | ipfs add -Q -n --hash sha3-224) 
echo -n '' | ipfs add -n --raw-leaves  --hash sha3-224 
# Ladonna J. Revay) z6cYNbecZSFzLjbSimKuibtdpGt7DAUMMt46aKQNdwfs™ (empty dir) 
ipfs add --raw-leaves --hash sha3-224 -r $WWW/web/blockringtm.gq/empty 
ipfs files stat /ipfs/z6cYNdLCyjgca6qswmT46NU9rS6UYDRfLMuGXpczGS1t/source
# Terrence V. Astol 
qm=$(echo 'Hello, World!' | ipfs add -Q -n --hash sha3-224); 
name $qm | xyml fullname
# Estella I. Markakis 
name $(ipfs add -Q -n -r $WWW/web/blockringtm.gq/empty) | xyml fullname
name $(ipfs add -Q -n -r --hash sha1 $WWW/web/blockringtm.gq/empty) | xyml fullname
cat message.txt | espeak -g 4 -s 180 --stdout > message.wav;
qm=$(ipfs add -Q --raw-leaves --trickle --chunker rabin-65536-524288-1048576 -w message.wav);
echo vlc http://cloudflare-ipfs.com/ipfs/$qm/message.wav
cat message.txt | espeak -g 4 -s 160 --stdout | ffmpeg -y -i - message.mp3;
qm=$(ipfs add -Q --raw-leaves --trickle --chunker rabin-65536-524288-1048576 -w message.mp3);
echo vlc http://cloudflare-ipfs.com/ipfs/$qm/message.mp3
qm=$(cat message.txt | espeak -g 4 -s 160 --stdout | ipfs add -q --raw-leaves --trickle --chunker size-1048576);

qm=$(ipfs add -Q --raw-leaves --trickle --chunker rabin-65536-524288-1048576 message.mp3);
firefox http://yoogle.com:8080/ipfs/$qm;
firefox http://siderus.io/ipfs/$qm;
firefox http://dweb.link/ipfs/$qm;
firefox http://cloudflare-ipfs.com/ipfs/$qm;
nslookup -type=NS ipfs.ga ns2.heliohost.org
ipfs config --json Experimental.UrlstoreEnabled trueipfs config --json Experimental.UrlstoreEnabled true
env IPFS_PATH=/mnt/HDD/IPFS/BACKUP ipfs add --raw-leaves --chunker rabin-65536-524288-1048576 -r .
env IPFS_PATH=/media/IPFS/IMAGES ipfs add --raw-leaves --trickle --chunker size-1048576 -w *.jpg
# vote: 
ipfs add --raw-leaves --chunker size-1048576 -w --hash blake2b-160 initiative.yml
# image on ipfs (bground) 
ipfs add --raw-leaves --trickle --chunker size-1048576 -w --hash sha1 
find $WWW -name *.png -exec ipfs add --raw-leaves  --trickle --chunker size-1048576 --hash sha1 {} \; 
find $WWW -name *.jpg -exec ipfs add --raw-leaves  --trickle --chunker size-1048576 --hash sha1 {} \;
locate -A RU/CIQ AF # PUBLIC_GATEWAYS: "/ipfs/QmNXFKyXNDMopGFrHRN9CNCg5Jy2Mroaitz9S4KkQYcKHa"
locate -A blocks/YZ/CIQ OI4 .data # HELLO: "/ipfs/QmdiPHSaVYJBkgeFfVLjy8rqb7dfqUsZcDd3EMVzcFxQt6"
locate -A MC/CIQ I67 .data # 404: /ipfs/QmXzR3p7eKVuDM58bDF4eeyoPVemQGWzLZ8NRpydhjDEHQ
locate -A YG/CIQ EP .data # page not found: /ipfs/QmTAWYwQcY9biYYDpdcMwzHjTrmMz1Gy8M4MmMok3UpHyc
locate -A 5X/CIQ J23 .data # GETTING_STARTED: "/ipfs/QmYwAPJzv5CZsnA625s3Xf2nemtYgPpHdWEz79ojWnPbdG"
locate -A RQ/CIQ GP .data # WELCOME_DOCS: "/ipfs/QmVLDAhCY3X9P2uRudKAryuQFPM5zqA3Yij1dY8FpGbL7T"
locate -A QV/CIQ OH .data # EMPTYOBJ: /ipfs/QmdfTbBqBPQ7VNxZEYEj14VmRuZBkqFbiwReogJgS1zR1n
locate -A X3/CIQ FT .data # EMPTYDIR: /ipfs/QmUNLLsPACCz1vLxQVkXqqLX5R1X345qqfHbsf67hvA3Nn
locate -A DZ/CIQ L7 .data # EMPTYFILE: /ipfs/QmbFMke1KXqnYyBBWxB74N4c5SBnJMVAiMNRcGu6x1AwQH
locate -A R2/CIQ NU .data # cat.jpg: /ipfs/Qmd286K6pohQcTKYqnS1YhWrCiS4gz7Xi34sdwMe9USZ7u
locate -A II/CIQ D4 .data # is_active: /ipfs/QmSX3f5QM41mJyPwaxECpNcam8XtEhTybkPm7FB71Kybgb
locate -A RU/CIQ AF .data # PUBLIC_GATEWAYS: "/ipfs/QmNXFKyXNDMopGFrHRN9CNCg5Jy2Mroaitz9S4KkQYcKHa"
locate -A VW/CIQ LP .data # gw_test: /ipfs/Qmaisz6NMhDB51cCvNWa1GMS7LU1pAxdF4Ld6Ft9kZEP2a
locate -A B5/CIQ DO .data # init: /ipfs/QmS4ustL54uo8FzR9455qaxZwuMiUhyvMcX9Ba8nUH4uVv (ping,readme, etc.)
locate -A JN/CIQ PH .data # ping: /ipfs/QmejvEPop4D7YUadeGqYWmZxHhLc4JBUCzJJHWMzdcMe2y (under QmS4ustL54uo8FzR9455qaxZwuMiUhyvMcX9Ba8nUH4uVv)
locate -A R3/CIQ BE .data # readme: /ipfs/QmPZ9gcCEpqKTo6aq61g2nXGUhM4iCL3ewB6LDXZCtioEB (under QmS4ustL54uo8FzR9455qaxZwuMiUhyvMcX9Ba8nUH4uVv)
locate -A 2F/CIQ IY .data # trying : /ipfs/QmXnnyufdzAWL5CqZ2RnSNgPbvCc1ALT73s6epPrRnZ1Xy
ipfs dht get  /ipns/$(ipfs key list -l| grep -w self| cut -d' ' -f 1) | xxd
locate -r /publish.sh$ | grep -v undo | ack "ipfs add" --shell --files-from=-


# archiving all web images ... \
find -L /usr/local/share/doc/civetweb/ -name *.jpg -exec ipfs add --raw-leaves  --trickle --chunker size-1048576 --hash sha1 {} \;


```
