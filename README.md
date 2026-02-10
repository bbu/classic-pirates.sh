classic-pirates.sh
==================

Keep track of your collection of classic Lego Pirates sets.

## What is this? ##

A simple and quick shell script to keep track of your collection of classic Lego Pirates sets released between 1989 and 2002. Know which sets you have (and in what quantity), which ones you want, and which ones you don't care about. The script is able to run on macOS, Linux and WSL on Windows, without any external dependencies.

## What's in a Piratefile? ##

The `Piratefile` is a small textual database that lists every set on a single line. The first column is the set number. Most regular set numbers start with `62`. Smaller promotional sets start with `1`. The second column is the 2-digit year when it was released.

The third column is what you would want to edit.

A value of `-` means that you don't have the set and are not interested in acquiring it. A value of `W` means that you don't have it, but want to acquire it. A numeric value indicates the number of copies you own. You can remove entire lines in case you would never want to own a particular set. Duplicate lines of the same set can exist, for example, to distinguish between a non-boxed, boxed or a sealed set.

The rest of the line contains the name of the set, with the eventual alternative European name in parentheses. You can also add additional notes at the end.

## How to use ##
```
./classic-pirates.sh
./classic-pirates.sh all
./classic-pirates.sh want
./classic-pirates.sh dont
./classic-pirates.sh have
./classic-pirates.sh fav
```

## Sample Output ##

![alt tag](https://raw.github.com/bbu/classic-pirates.sh/master/output.png)

## Why use this when there are so many online set databases? ##

A simple text file is much easier to update and keep private. As the sets are becoming rare and expensive collectible items, it is useful to have their numbers in one place, and be able to copy and paste the number in eBay search queries, for example.