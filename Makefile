hello_curses: hello_curses.o
	gcc -o hello_curses hello_curses.o -lncurses

hello_curses.o: hello_curses.c
	gcc -c hello_curses.c

clean:
	rm -f hello_curses hello_curses.o

