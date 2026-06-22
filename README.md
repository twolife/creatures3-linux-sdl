# Creatures3 Linux SDL hack

This repository contains replacement code for the *libSDLStretch.so* library
found in the Linux version of ''Creatures: Internet Edition'' released in 2001
by [Linux Game Publishing](https://en.wikipedia.org/wiki/Linux_Game_Publishing)

This allows you to remove the bundled *libSDL-1.2.so.0* and use the one
provided by your operating system (in 2026 this means using sdl12-compat
instead of a real SDL-1.2)

You can found all the gory details (*"why is this even needed at all ??"*)
[here](https://twolife.be/wiki/lokigames:creatures3)


## Requirements

Make sure you have a 32-bit capable C++ compiler.

You are most likely running a Linux distribution on a shiny 64 bits CPU,
but the binaries you are trying to run are build for the classic 32 bits PC
architecture.
In the Debian/Ubuntu world, you will need to install the *g++-multilib* package.


## Usage

Build the code:

    $ make

Copy the resulting *libSDLStretch.so* to your game directory and run the game:

    $ SDL_VIDEODRIVER=x11 creatures3
