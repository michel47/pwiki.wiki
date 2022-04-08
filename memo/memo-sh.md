# memo file : $HOME/.memo/memo.*


## tailwind css
npx tailwindcss -i ./src/input.css -o ./dist/output.css --watch

## anbox
sudo systemctl --user stop anbox-session-manager.service
sudo systemctl stop anbox-container-manager.service
sudo systemctl start anbox-container-manager.service
systemctl status anbox-container-manager.service
systemctl --user start anbox-session-manager.service
systemctl --user status anbox-session-manager.service
anbox launch --package=org.anbox.appmgr --component=org.anbox.appmgr.AppViewActivity



## arbtt (automatic rule-based time tracker)
arbtt-stats -f '$sampleage <= 24:00' 
arbtt-stats  --filter='$date>='`date +"%Y-%m-%d"`

# rounding time for timesheets:
perl -S tround.pl 4:32 $(date +%d)

# grab pixel color under mouse
sudo apt-get install grabc
xdotool getmouselocation | sed -e 's/x://' -e 's/y://' -e 's/ screen:.*$//'
xwd -root -silent | convert xwd:- -depth 8 -crop "1x1+$X+$Y" txt:- | grep -om1 '#\w\+'
import -window SomeWindow -crop 1x1+X+Y /tmp/grab.jpg


# captive network detection (hotels)
curl -i https://clients3.google.com/generate_204

# show display property: 
xprop -root

# show window geometry
#  see also:
# - https://unix.stackexchange.com/questions/14159/how-do-i-find-the-window-dimensions-and-position-accurately-including-decoration
# - wmiface: https://www.linux-apps.com/p/1127388
xwininfo
xwininfo -id $(xdotool getactivewindow)
xdotool getactivewindow getwindowgeometry
xdotool selectwindow getwindowgeometry
xprop -id $(xdotool selectwindow) | grep EXTENT

# timelog:
start $project
stop $project
history | perl -S since.pl $(stat -c %Y history.log)

HISTSINCE=$(stat -c %Y $HOME/.bash_history)
perl -S stamp.pl $HISTSINCE


perl -S stamp.pl 0 -29318100

gzip -cd -k $HOME/.../ipfs/CIQ.loh.gz | perl -S uniq.pl | gzip -c > CIQ.loh.gz~

# test if shell is interactive or not ?
# see also: https://ipfs.io/ipfs/QmdGcPr65iMKNJXtJreELqj9jHSQAY2E3nkXa5Ked6eLck/
if echo $- | grep -q -e i; then
 echo interactive
fi

case $- in
*i*)    # interactive shell
;;
*)      # non-interactive shell
;;
esac


# surge.sh command
pandoc -s index.md  -o index.html
surge list # list all domains you have access to
surge . example.com
surge teardown example.com # tear down a published project
surge whoami
# surge login         only performs authentication step (see ~/.netrc)
# surge logout        expire local token (in ~/.netrc)


# deflate zlib data:
zfile=/tmp/object.z 
curl -o $zfile http://127.0.0.1:8390/ipns/hologit.ml/rgutenberger/hgit.git/objects/1f/6868372aa064a1a0f1a090017d2803440d1317
#pigz -d -z -k -c $zfile | xxd
printf "\x1f\x8b\x08\x00\x00\x00\x00\x00" |cat - $zfile | zcat | xxd

# (opensea) carep extract :
git hash-object -t tree /dev/null
tokenid=18791618300568609234455454998567998769890912531854579616928178010235435220993
api_url="https://api.opensea.io/api/v1/assets?offset=0&limit=1&token_ids=$tokenid"
png=$(curl -s $api_url | jq -r .assets[0].external_link)
curl -s $png | convert png:- ppm:- | tail +4 | pigz -z -d -c | openssl sha1 -r

xdg-open "https://api.opensea.io/api/v1/assets?offset=0&limit=1&token_ids=18791618300568609234455454998567998769890912531854579616928178026728109637633"


# pick one image
ls -1 *.jpg | randomize.pl | head -1 | xargs eog


# decode puny domain / site
grep 'xn--' dns.md | sed -e 's/\\-/-/g' | punycode.pl | sed -e 's/puny: //' | tee puny.md 


# timestamp to date (sh)
date -d @$(date +%s)


cut -d' ' -f4 ~/.cache/locate/styb.log | tac | head -150 | viewi
# a2ps | ps2pdf
file=README.txt
cat $file | a2ps -r -A fill -o - | ps2pdf - ${file%.*}.pdf
ack . paper*.txt  | a2ps -1 -r -o - - | ps2pdf - papers.pdf


# colored less
cat screenlog.0 | less -r
cat screenlog.0 | less -R


# getting IP address:
ip=$(curl -4 icanhazip.com)

(cd images; locate -e /BG bg | grep '\.jpg$' | grep -v -e tantric -e XPN -e SFW > bg_img1.lof; xrand.sh bg_img1.lof)
(cd images; xrand.sh bg_img.lof)
(cd images; xrand.sh img_jpg.lof)

# find recent big file
find ~ /tmp /var/ /run/ -type f -mtime -1 2>/dev/null | tee yesterday.log | sbys
find ~ /tmp /var/ /run/ -type f -atime +700 2>/dev/null | tee old.log


# find recent:
find ~ -mtime -1 -name "*.md" | sbyt

# remove zero files
find . -size 0 -delete

# email via webdav
cd /media/cloud/Tommy/mail
mount $PWD
cd drit.ml
ls -la api/cur
ls -la michel/cur
ls -l1 api/.Archive/cur


# get a random image:
eog "$(find . -name '*.jpg' | randomize.pl | head -1)"

# find yesterday files :
find ~/repo/*/ -mtime -2 -name '*.md' 2>/dev/null | grep -v undo

# get a webpage w/ its dependancies using wget
url=http://localhost:8088/gitlab.com/websites/offline.127/index.html
wget --page-requisites --timestamping --no-clobber --convert-links  --no-directories --no-host-directories --span-hosts --directory-prefix _web --adjust-extension $url
wget --page-requisites --timestamping --no-clobber --convert-links  --no-directories --no-host-directories --span-hosts --directory-prefix _web --adjust-extension -F -i _web/index.html

IPFS_CONTAINER=ipfs-node
perl -S localip.pl
perl -S publicip.pl
curl -sL http://iph.heliohost.org/cgi-bin/remote_addr.pl 
curl -sL https://dyn℠.ml/cgi-bin/remote_addr.pl
curl -sL https://postman-echo.com/ip?format=text
curl -sL https://www.cloudflare.com/cdn-cgi/trace
docker exec $IPFS_CONTAINER ifconfig eth0

# atime, mtime, ctime
stat -c '%X %Y %Z' $file

cachedir=$HOME/.cache/duc
duc index -d $cachedir/root.db -x /
duc gui -d $cachedir/root.db /;

# add a file to vlc playlist
find -L . -maxdepth 2 -name '*.mp4' -o -name '*.mkv' -o -name '*.webm' > list.m3u ; vlc list.m3u

vlc --one-instance --playlist-enqueue video.mp4
# vlc intro mode 
log2m3u | vlc --run-time=3 -
# see also
#  - [1](https://askubuntu.com/questions/997691/how-to-play-first-n-seconds-of-each-file-from-a-playlist)
#  - [2](https://www.reddit.com/r/VLC/comments/g5kao7/is_there_a_way_to_play_the_first_n_seconds_of/)

# see also [1](https://app.getpocket.com/read/35212341)
sudo apt-get install inotify-tools
inotifywait -rme modify,attrib,move,close_write,create,delete,delete_self $HOME/queue

echo "Michel G Combes:\n phone: +41 76 76 0 9400\n" | nc termbin.com 9999

grep -v -e tantr -e merry ~/.local/share/mutables/sname.log | dee ~/.local/share/mutables/sname.log

ipfs add  https://cdn.statically.io/og/theme=dark/We%20aRRRRRE.png

curl -i https://cloudflare.com/cdn-cgi/trace


# finding regex in all *. md file w/ ack
regex="stuff to find"
locate -e -r '\.sh$' | ack --files-from=- "$regex"
locate -e -r '\.md$' | ack --files-from=- $regex
locate -e -r '\.yml$' | ack --files-from=- $regex
locate -e -r '\.csv$' | ack --files-from=- $regex
locate -e -r '\.js$' | ack --files-from=- $regex | cut -c -132
locate -e -r '\.html$' | ack --files-from=- $regex | cut -c -132

locate -e -r '_config.yml$' | ack --files-from=- $regex
# removing empty file (size zero)
find . -size 0 -delete -print

sort -g twipfsy.log | dee twipfsy.log 

# pi: perl -e 'printf "%s",2*atan2(1,0)'

find . -size 0 -delete -print

ack $1 --shell ~/bin ~/repo/*/bin
ack $1 --perl ~/bin ~/repo/*/bin

# pcmanfm
pcmanfm "search:///media/michelc/4TB/images?&name=brand*&mime_types=inode/directory"

grep michel index.log | cut -d' ' -f 5- | sed -e "s,^,$PWD/," | viewi 


# download a video from the clipboard
xclip -o | downlo.pl
youtube-dl -F "$(xclip -o)" | grep -v only
youtube-dl -F "$(xclip -o)" | grep -e "audio only" | head -1 
youtube-dl -F "$(xclip -o)" | grep -e "video only" | head -1 

youtube-dl -r 50K -f 'bestaudio' -k "$(xclip -o)"
youtube-dl -r 50K -f '160+140' "$(xclip -o)"
youtube-dl -r 50K -f '278+249' "$(xclip -o)"
youtube-dl -r 50K -f '17' -k "$(xclip -o)"
youtube-dl -r 50K -f '22' -k "$(xclip -o)"
youtube-dl -r 50K -f 'best' -o '%(title)s-%(id)s.f%(format_id)s.%(ext)s' -k "$(xclip -o)"
youtube-dl -r 50K -f 'best[height <=? 360]' -k "$(xclip -o)"
youtube-dl -r 50K -f 'best[height <=? 720]' -k "$(xclip -o)"

# takahashi slides:
 ack 'css?family=Oswald' --html ~ /data/home/michelc ~/repo/usb

# microsoft & docker
xdg-open https://blog.sixeyed.com/how-to-dockerize-windows-applications/
# powershell
docker run -it --rm microsoft/nanoserver powershell
# .NET
docker pull microsoft/dotnet

# gitlab docker
sudo docker run ruby:2.6
# xeyes
docker run --rm -it --net=host -e DISPLAY -v $HOME/.Xauthority:/root/.Xauthority fr3nd/xeyes

# seach in a particular set of files
locate -b IPMS.pm IPFS.pm | grep -v -e 'undo' -e 'swap' > /tmp/list-$$.lof; ack --files-from=/tmp/list-$$.lof 'ua->post.*orm'
# rebuild jekyll from git-toplevel
gnome-terminal -- sh -c "cd $(git rev-parse --show-toplevel) && jekyll build --watch"

docker run --rm --volume="$PWD:/srv/jekyll" -it jekyll/minimal jekyll build



# look-up in Jekyll's config
locate -b _config.yml | ack ignore --files-from=-

ack -l -i gitbook ~/repo/gitlab.com --type=readme


# backup extensions \
locate -b .crx | grep -e '\.crx$' | xargs -I{} cp -n -p {} '/mnt/usb/Downloads/extensions' 

# get ressource from an html file
wget -p  -F -i series.htm

# json conversion (to and from)
ipfs dag get QmSsAJx83QGWnMT2vzya9zwKxsNvUQLnrXRxq1gy93Jckf | json_xs -t yaml
cat $WWW/bitmoji/10.31.1013_0/_metadata/computed_hashes.json | json_xs -t yaml | less

# nid
nid.pl -y mailto:michelc@blockringtm.ml


# start/stopping next cloud
sudo service snap.nextcloud.apache stop
sudo service snap.nextcloud.apache start

# git.io shortcut for gitlab
curl -i https://git.io -F "url=https://github.com/willforge" -F "code=wf"
curl -i https://git.io -F "url=https://github.com/orgs/Krysthal-IO" -F "code=kio"
xdg-open https://git.io/JUqzN


pkill -x -TERM ipfs
pkill -x -TERM civetweb

perl -S fullname.pl $(ipfs config Identity.PeerID)

sort /media/IPFS/MEDIA/filestore/yturls.txt | uniq | perl -S excerpt.pl | downlo.pl 

# bandwidth monitor: [*](https://www.binarytides.com/linux-commands-monitor-network/)
bmon -p enx0c5*,wlp*
sudo nethogs
sudo iftop -i enx0c5b8f279a64
sudo iftop -i wlp58s0
service vnstat status; vnstat
vnstat -l -i enx0c5b8f279a64
vnstat -l -i wlp58s0

# free access research papers vs. Elsevier
# Sci-Hub
/usr/bin/xdg-open https://sci-hub.tw/
# Unpaywall 
/usb/bin/xdg-open https://unpaywall.org/


ctags-exuberant -f ~/.vimtags/tags -h ".js" --totals=yes --tag-relative=yes --fields=+akst -R
sed -i -E '/^(if|switch|for|function|module\.exports|it|describe).+language:js$/d' tags
ctags-exuberant -h ".js" -R . ../snippets/js ../jsring/js ../mychelium/js

/home/michelc/ipfs/ipfs-update versions | head -3

# cleanup after iriunwebcam
iriunwebcam &&
sudo rmmod v4l2loopback; sudo modprobe v4l2loopback exclusive_caps=1

v4l2-ctl -d /dev/video0 -l
v4l2-ctl -d /dev/video1 -l
sudo modprobe v4l2loopback
ffmpeg -f x11grab -r 12 -s 1280x720 -i :0.0+70,74 -vcodec rawvideo -pix_fmt yuv420p -threads 0 -f v4l2 /dev/video0
ffmpeg -f x11grab -r 6 -s 1280x720 -i :0.0+70,74 -vcodec rawvideo -pix_fmt yuv420p -threads 0 -f v4l2 /dev/video1

ffplay -v 0 -loop 0 $HOME/.../ipfs/usb/AUDIO/filestore/OM-MANTRA*.mp3 &

#music daemon: mpd / mpc / ncmpcpp
# see also https://musicpd.org/doc/mpc/html/
sudo mpd add /
sudo mpd --kill

# converting m4a to mp3
in=/media/$USER/4TB/audio/YouTube/in.m4a
ffmpeg -i $in -vn out.mp3


perl -S Markdown.pl ~/pwiki/README.md | lynx -stdin

ack 'stringify' --color --js ~/repo | cut -c -256 | less -R

echo "Hello, World!" | sk224

ver=1cd281f
echo https://github.com/showdownjs/showdown/tree/$ver/dist
cat <<EOT | xargs -L 1 ipfs add -Q
https://api.github.com/repos/showdownjs/showdown/zipball/1.9.1
https://api.github.com/repos/showdownjs/showdown/zipball/master
https://raw.githubusercontent.com/showdownjs/showdown/master/dist/showdown.js
https://raw.githubusercontent.com/showdownjs/showdown/master/dist/showdown.js.map
https://raw.githubusercontent.com/showdownjs/showdown/$ver/dist/showdown.min.js
https://raw.githubusercontent.com/showdownjs/showdown/$ver/dist/showdown.min.js.map
https://raw.githubusercontent.com/showdownjs/showdown/master/dist/showdown.min.js
https://raw.githubusercontent.com/showdownjs/showdown/master/dist/showdown.min.js.map
EOT
# https://github.com/showdownjs/showdown/commit/4378abb4fa5a8d9913abee60b4459d3350ba8300
#https://github.githubassets.com/images/icons/emoji/octocat.png

locate showdown. | xargs -L 1 ipfs add -Q --ignore=clear.txt --ignore-rules-path=.ipfsignore

#get ipfs id addresses : 
ipfs swarm addrs local --id

env MEMO_PATH=/home/$ALT/admin memo

# position of a window (X11)
xwininfo -id $(xdotool getactivewindow)

# favicon
convert favicon.png -resize 96x96 favicon-96x96.png
convert favicon.png -resize 64x64 favicon-64x64.ico

convert preview.jpg --crop 5760x3015 pcrop.jpg
convert eot-bahud.jpg -rotate 270 _eot-bahud-r.jpg 
convert -rotate 90 eot-cexyf.jpg eot-cexyf-r.jpg 
convert -transpose eot-cexyf.jpg eot-cexyf-t.jpg 
convert -flip eot-foxeb.jpg _eot-foxeb-i.jpg
convert -flop eot-foxeb.jpg eot-foxeb-o.jpg 


# old GearHead CIF webcam control (reset) \
guvcview 


# barebone vim
file /etc/motd
vim -u NONE $file

# enable CIF video : guvcview
# video frame viewer: harvid
harvid -C 256 /mnt/usb/Downloads/videos/
xdg-open http://127.0.0.1:1554/
xdg-open https://meet.jit.si/mychelium # jitsi
xdg-open https://meet.jit.si/michel # jitsi



# website domain
grep $(date +'%Y.%m') /home/michelc/pwiki/expiration.md 
cat $(locate -A -b DNS .csv |grep -v -e undo -e swp) | grep spot
.

# cloning current directore from github
git clone https://$(pwd | sed -e "s,$HOME/,,").git; \
mv $(basename $(pwd))/.git .; rmdir $(basename $(pwd))
.

# civet web: 
export WWW=${WWW:-/usr/local/share/doc/civetweb/public_html}
civetweb
.

# brakets (code collab.)
brackets --args --enable-media-stream

# run last downloaded video from ipfs
tac ~/Downloads/videos/videos-playlist-ocean.m3u | grep 8046 | vlc -

# video info
vin=myvideo.mp4
ffprobe -hide_banner -i "$vin"
ffprobe -hide_banner -show_format -i "$vin"
ffprobe -hide_banner -show_streams -i "$vin"
# extract the video only 
qm=QmU2EuMsQyuurz1c8duTAzjfV71abV4Ej6TpYtjMaUo21s
ffmpeg -ss 00:00:14 -t 00:01:35 -i http://127.0.0.1:8080/ipfs/$qm -an -filter:v "setpts=2.0*PTS" -r 24 -b:v 96k -bufsize 96k output96k.webm
ffmpeg -ss 00:00:14 -t 00:01:35 -i movie.mp4 -acodec copy -vcodec copy -async 1 cut.mp4
.

# make is small ...
vin=MVI_1234.MOV
ffmpeg -y -v 0 -hide_banner -i "$vin" \
-acodec libmp3lame -ac 1 -vcodec libx265 \
   -vf scale="trunc(oh*a/2)*2:360" "${vin%.*}.mp4"

vin=in.mp4
vid=${vin##*/}
height=240
ffmpeg -y -v 0 -i "$vin" \
   -fs 20971520 \
   -acodec libmp3lame -ac 1 \
   -vcodec libx265 \
   -vf scale="trunc(oh*a/2)*2:${height}" \
   -hide_banner "${vid%.*}_${height}p.mp4"


# execute code w/ YAML:
python -c 'import yaml; yaml.load("!!python/object/new:os.system [echo EXPLOIT!]")'

ipfs config --json Experimental.FilestoreEnabled true
env IPFS_PATH=/media/michelc/4TB/IPFS/MEDIA ipfs add --nocopy --raw-leaves --trickle --chunker rabin-65536-524288-1048576 -w *.mp4
env IPFS_PATH=/media/michelc/4TB/IPFS/IMAGES ipfs add --nocopy --raw-leaves --trickle --chunker size-1048576 -w --hash sha1 --cid-base base58btc  *.jpg
env IPFS_PATH=/media/michelc/4TB/IPFS/IMAGES find /media/michelc/4TB/images -name "*.jpg" -exec \
  ipfs add --nocopy --raw-leaves --trickle --chunker size-1048576  --hash sha1 --cid-base base58btc  {} \;


# emptydir:
qmemptyd=$(ipfs object new unixfs-dir)
qmempty=b$(echo "0170 0004 0a02 0801" | xxd -r -p | base32 | tr -d ' =' | tr '[:upper:]' '[:lower:]')
ipfs get -o empty$$ /ipfs/$qmempty;
ipfs add -Q -n -r empty$$;
rmdir empty$$
.


cd mp4; ipfs add --nocopy --raw-leaves --trickle --chunker rabin-65536-524288-1048576 -w *.mp4



# gravatar:
xdg-open https://gravatar.com/avatar/$(echo -n mgcombes@gmail.com | openssl md5 | cut -d' ' -f2)

# PDF editor:
mypdf=print.pdf
$(locate -r /masterpdfeditor4\$ | head -1) $mypdf
$(locate -r /masterpdfeditor5\$ | head -1) $mypdf
/mnt/usb/opt/master-pdf-editor-5/masterpdfeditor5 $mypdf
.

# vnc session:
xtigervncviewer -SecurityTypes VncAuth -passwd $HOME/.vnc/passwd :1
.

# recover from gnome crash
mutdir=$HOME/etc/mutables
ipfs add -w -r .gnome2 .gconf .cache/compiz* .cache/gnome*  .dbus  ~/.config/dconf/user >> $mutdir/crash.yml
rm -rf  .gnome2 .gconf .cache/compiz* .cache/gnome*  .dbus  ~/.config/dconf/user
.

# running jekyll 
wname JEKYLL; jekyll build --watch
JEKYLL_ENV=production jekyll build
.

# 
xargs -L 1 youtube-dl -k <<.
https://youtu.be/9kjWC48a8gk
.
youtube-dl -u "mgc04@yahoo.com" $url
# /!\ fb don't allow youtube-dl login anymore :(
url=https://www.facebook.com/sabrina.payonk/videos/10222782190605030/
youtube-dl -u "sue.pbzorf" $url

# Jekyll's Gemfile for netlify
ipfs get -o Gemfile QmXhwcf64bYMQc6dVvsvydrk8MVnaqxke8cBhkr5VCusjz
.

#channel player:
ytid=9kjWC48a8gk
xdg-open https://bafybeichv5owia6b5wctwi66yi6y5xkzuzmhqnpicj4nboad4f6n65tu5q.cf-ipfs.com/#$ytid
.

# setting default browser
http://127.0.0.1:8080/ipfs/QmPGxCwAQeF3fGQ6DSnjJayhu6Jec2zwRxNbv9njaMKAcD/
.

# BTsync
systemctl status resilio-sync
# stopping rslsync service ...
sudo systemctl stop resilio-sync
# starting rslsync service :
sudo systemctl start resilio-sync
xdg-open http://127.0.0.1:8888/gui
.

# icons defined in ~/.Xresources
xrdb -merge ~/.Xresources
.


# QRcode :
url=http://example.com
/usr/bin/xdg-open "https://chart.googleapis.com/chart?cht=qr&chs=222x222&choe=UTF-8&chld=H&chl=$url"

# work related image need to be moved to PreviousWork for archiving
mv !$ /media/michelc/4TB/PreviousWork/pending/


# finding files modified this week
find ~ -mtime -7 -name *.html | grep -v '\.config'
find /mnt/usb/repos -mtime -7 -name *.html

