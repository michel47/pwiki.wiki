#

file=${1:-MorningClarity.md}

cd Morning
sh ./morning $file
cp -p $file ..
cd ..

exit $?

true; # $Source: /my/wraper/scripts/morning.sh$
