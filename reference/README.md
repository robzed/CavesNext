# Original Versions

# Overview

In this folder are the original text versions of caves.

 * caves128_c99.c - this is the version you should compile - it's a minor update on the K&R version
 * caves128_k&r.c - this is the original, written in K&R C ... yes, it's that old :-)
 * caves129.lua - this is the Lua version.
 * caves_term_wrapper.lua - this is a wrapper for a version you don't have, used as part of an Easter Egg in Forlorn Fox.


## Compiling the C version

It's a text only game that only uses C and the C standard libraries, so is pretty easy to compile on any target. 

To compile you might do the following:

    gcc caves128_c99.c -o caves128_c99 


To run you might do the following:

    ./caves128_c99

Exact instructions vary depending upon the machine - and obviously you need to run in a suitable terminal, command line or shell that allows keyboard input and text output. 

## Running the Lua Version

As far as I remember, this uses Lua 5.2, but seems to run in LuaJIT as well.

    lua caves129.lua

Obviously you need to run this in a terminal/shell. 
