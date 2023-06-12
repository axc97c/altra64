# Altra64

Alternative Everdrive64 menu

`Altra64` is an open source menu for [Everdrive64](http://krikzz.com/) and ed64+ and is based on a fork of alt64 which was
originally written by saturnu, and released on the
[Everdrive64 forum](http://krikzz.com/forum/index.php?topic=816.0).

## Setup
For some reason (if you use github desktop), there are some issues with cloning the repo.
To work around (if you receive a fatal error) use the command line, e.g.:
`git clone -b develop-devcontainer https://github.com/networkfusion/altra64.git`
`cd altra64`
`git submodule init`
`git submodule update`

## Building

You can use dev containers within VSCode.
Click the blue button in the bottom left corner and "reopen in container".
It will take a few minutes on the first run to initialize.

### Build `Altra64`

To build the Rom

from the projects root directory, using a dev container, you can open a bash terminal and run `make`



If it all worked, you will find `OS64.v64` in the `bin` directory.


### Clean `Altra64`

Finally, we can clean the build objects from the project

from the projects root directory, using a dev container, you can open a bash terminal and run `make clean`

Enjoy!
