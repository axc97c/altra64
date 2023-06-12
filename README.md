# Altra64

Alternative Everdrive64 menu

`Altra64` is based on a fork of `alt64` that was originally written by saturnu, and released on the [Everdrive64 forum](http://krikzz.com/forum/index.php?topic=816.0). 
After a period of inactivity, and since there was no up-to-date source controlled version, the project was forked to GitHub in 2017 and after significant changes, renamed.
It currently works with the following OEM flashcarts:
* V1
* V2
* V2.5
* V3

It has since been adjusted to work on the ed64+ clone.

## Setup
For some reason (if you use github desktop), there are some issues with cloning the repo.
To work around (if you receive a fatal error) use the command line, e.g.:
`git clone -b develop-devcontainer https://github.com/networkfusion/altra64.git`
`cd altra64`
`git submodule init`
`git submodule update`

For some reason libyaml might cause issues in docker due to windows line endings. It works without changes in the CI.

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
