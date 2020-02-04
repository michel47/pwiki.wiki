#

if  curl -I 0.0.0.0:4567; then
xdg-open http://0.0.0.0:4567
else
gollum --config=config.rb 
fi
