#!/bin/bash

# chmod +x mybash.sh
# make: Runs the very first target defined in your Makefile.
# make <target_name>: Executes a specific target.
# make -f <filename>: Tells make to use a specifically named file instead of
#                     the default "Makefile".
#
# (1) Basic Find and Replace:
#     To replace the first occurrence of the word "apple" with "orange" 
#     on every line:
#     sed 's/apple/orange/' fruits.txt
# (2) Global Replace (All Occurrences):
#     By default, sed only changes the first match per line. 
#     Add the /g flag to change every occurrence:
#     sed 's/apple/orange/g' fruits.txt
# (3) In-Place Editing:
#     By default, sed outputs the changes to your terminal 
#     without modifying the original file. 
#     Use the -i flag to save edits directly to the file:
#     sed -i 's/apple/orange/g' fruits.txt
#
#
# tar
#------------------------------------
# Create
#
# tar -cvf archive.tar /path/to/folder
# Creates a new tar archive (c), 
# shows progress in the terminal (v), 
# and names the output file (f).
#
# Extract
# tar -xvf archive.tar
# Extracts (x) the contents of a tar file 
# into the current directory.
#
# Compress
# tar -czvf archive.tar.gz /path/to/folder
# Creates an archive and compresses it using gzip (z).
#
# Decompress
# tar -xzvf archive.tar.gz
# Extracts a compressed gzip tar archive.
#
# List
# tar -tvf archive.tar
# Lists (t) all the files inside an archive without extracting them.
#
#


echo "Hi ..... running Configure.sh to create Makefile"
cd /home/max/Desktop
pwd
rm findresults.txt
cd /usr/include
pwd
find . ncurses.h > /home/max/Desktop/findresults.txt
fileexistsvar=$(tail -n1 /home/max/Desktop/findresults.txt)
echo "fileexistsvar == $fileexistsvar"
if [[ "$fileexistsvar" == "ncurses.h" ]]; then
     echo "ncurses.h FOUND"
     cd /home/max/Downloads/hello_curses
     pwd
     rm Makefile
     echo "hello_curses: hello_curses.o" > Makefile
     echo -e "\tgcc -o hello_curses hello_curses.o -lncurses" >> Makefile
     echo "" >> Makefile
     echo "hello_curses.o: hello_curses.c" >> Makefile
     echo -e "\tgcc -c hello_curses.c" >> Makefile
     echo "" >> Makefile
     echo "clean:" >> Makefile
     echo -e "\trm -f hello_curses hello_curses.o" >> Makefile

     echo "***** grep test *****"
     grep ":" Makefile

     echo "***** sed test *****"
     cp hello_curses.c testcurses.c
     cp Makefile Makefile_testcurses
     sed -i 's/hello_curses/testcurses/g' Makefile_testcurses

     echo "***** end *****"
else
     echo "ncurses.h NOT FOUND, NOT CREATING MAKEFILE!!!!!"
fi



#make -f Makefile clean
#make -f Makefile 
