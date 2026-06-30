/* sudo apt install libncurses5-dev libncursesw5-dev */
/* sudo apt install make */
/* sudo apt install gcc */


/*********************************************************
The Fundamental Lifecycle Functions

Every ncurses application follows a strict structural lifecycle:

initscr(): Initializes the screen, sets up memory, 
and determines the terminal type.

cbreak() / raw(): Disables line buffering so keypresses 
are available to the program immediately.

noecho(): Prevents characters typed by the user 
from automatically displaying on the screen.

refresh(): Flushes the memory buffer to draw updates 
onto the actual visible terminal screen.

endwin(): Deallocates memory and restores normal 
terminal behavior before exiting.
**********************************************************/

#include <ncurses.h>

int main() {
    // 1. Initialize the screen
    initscr();            
    cbreak();             // React immediately to inputs
    noecho();             // Do not echo typed keys to screen
    curs_set(0);          // Make the cursor invisible

    // 2. Render Text to the Frame Buffer
    // Syntax: mvprintw(y, x, "text") - Y coordinate comes first
    mvprintw(5, 10, "Welcome to the Curses Tutorial!");
    mvprintw(7, 10, "Press any key to exit...");

    // 3. Refresh to push frame buffer content onto the screen
    refresh();            

    // 4. Wait for user input
    getch();              

    // 5. Clean up and restore terminal state
    endwin();             
    return 0;
}

