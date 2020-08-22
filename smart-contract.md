# Smartcontract

Piece of code that modify mutables
and accepts as first argument ($1) the immutable hash of itself
and as second argument a "rack" style environment
and respond to a call method that gives a 3 element array response
[status,header,body]


- run contract locally
- run contract in your browser
- run contract on repl.it or any other REPL server
- run contract as a github action



exemple:
```sh
# to run contract : "hello.qsc"
qsc=QmQMSbccamCxtDGknx3cqXHDkFBeJG2PG92phjnTk8nL5W
rel=QmRd1p5rexNvDnrA62Ab7mxXvbEJ7dQTAazuDfVP3i5KXB
ipfs cat $rel/qscwrap.sh | sh /dev/stdin $qsc | tee qscwrap.log
qmout=$(grep qmout qscwrap.log | cut -d' ' -f 2)
ipfs ls $qmout

```

the result of the execution of the qsc is :
[QmNbGBfc1frBh9KH3mqZLoNaWBybxCifFDkVJ1YSUQhYDE][1]

[1]: http://localhost:8080/ipfs/QmagH2H5WrwBRshcxf9mvcCwvh7iACjWn7SsaWrcdX1qP3/std341



