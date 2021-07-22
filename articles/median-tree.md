# Median Spliting the tree in two

We have a very large set of numbers, and we would like to compute the median value

we would like to have an spacially fragmented algorythm we can use to iteratively
compute the result.

## our algorithm

we do a sorted tree insertion each time we have a new node 
and locally accumulate the count of each sub-tree nodes
we then propagate the update towards the root of the tree.

Hence with minimal operation we have for each nodes containing the necessary value
to compute the global median


## caveats

- this works if the tree is balanced,s
- therefore some rebalancing is required over time to avoid any DDoS on the tree.
