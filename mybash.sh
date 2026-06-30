#!/bin/bash

# chmod +x mybash.sh
# make: Runs the very first target defined in your Makefile.
# make <target_name>: Executes a specific target.
# make -f <filename>: Tells make to use a specifically named file instead of
#                     the default "Makefile".

echo "Hi ..... make clean then make hello_curses app"
make -f Makefile clean
make -f Makefile 
