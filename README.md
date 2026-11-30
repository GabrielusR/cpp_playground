# CPP PLAYGROUND

## A space for random C++ tinkering.

The way to use this is to build the code in /deps as libraries.

Then link the correspondent library to the main executable.

In order to do this you need to call the build.sh script passing the following arguments:

* $1 - The build system generator you want

* $2 - If it should generate Debug or Release build

* $3 - Which library it should link to (e.g. "bintree", "linkedlist", etc.). Default: bintree.

* $4 - If it should compile to STATIC or SHARED library. Default: STATIC.

Debug built executable will link to Debug libraries, while Release executables will link to Release libraries.

To make this work the library source files and includes (on deps/) should match the name of the target library (ideally).
