#

ipfs add -w *.md
if  curl -I 0.0.0.0:4567; then
xdg-open http://0.0.0.0:4567
else
echo http://0.0.0.0:4567
gollum --config=config.rb 
fi
