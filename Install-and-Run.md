## Install

RTM-GWAS runs on Linux, Windows, and macOS. The pre-built binaries can be downloaded from <https://github.com/njau-sri/rtm-gwas/releases>.

To build RTM-GWAS from source, a modern C++ compiler with C++11 support is required. RTM-GWAS consists of four modules which are separated into different repositories.

* [rtm-gwas-snpldb](https://github.com/njau-sri/rtm-gwas-snpldb): the SNP linkage disequilibrium block module (SNPLDB)

* [rtm-gwas-gsc](https://github.com/njau-sri/rtm-gwas-gsc): the genetic similarity coefficient (GSC) module for computing the GSC matrix and its eigenvectors based on genome-wide molecular markers

* [rtm-gwas-assoc](https://github.com/njau-sri/rtm-gwas-assoc): the association analysis module (ASSOC) for association test using restricted two-stage multi-locus multi-allele model

* [rtm-gwas-gui](https://github.com/njau-sri/rtm-gwas-gui): the graphical user interface module (GUI)

[LAPACK](http://www.netlib.org/lapack/) and [Boost](https://www.boost.org/) libraries are required to built SNPLDB, GSC and ASSOC modules, and [Qt](https://www.qt.io/) is required to build GUI module.

Please check the building script [install.sh](https://github.com/njau-sri/rtm-gwas/blob/master/install.sh) and compiling environment guide [compile-env.md](https://github.com/njau-sri/rtm-gwas/blob/master/compile-env.md) in this repository for more details. Specify a valid target to compile

    ./install.sh <target>

In which the target is: `win32` for targetting 32-bit Windows; `win64` for targetting 64-bit Windows; `glnx64` for targetting 64-bit GNU/Linux and `macos` for targetting 64-bit macOS.

## Run

RTM-GWAS runs both with graphical user interface (GUI) and command-line interface (CLI).

### RTM-GWAS GUI

Execute the GUI program `rtm-was-gui`.

![RTM-GWAS-GUI](images/main.png)

On Linux, the Qt runtime library is required. If `rtm-was-gui` cannot be launched, it means that the Qt runtime have not been installed. Then you need to install the library from the system terminal, for example

**Version 2019.2 and later**

- Ubuntu/Debian: `sudo apt install libqt5widgets5`

- Fedora/CentOS: `sudo yum install qt5-qtbase-gui`

**Version 2019.1 and earlier**

- Ubuntu/Debian: `sudo apt install libqtgui4`

- Fedora/CentOS: `sudo yum install qt-x11`

### RTM-GWAS CLI

First, open `Command Prompt` on Windows or `Terminal` on Linux/macOS, then execute each module binary `rtm-gwas-snpldb`, `rtm-gwas-gsc`, `rtm-gwas-assoc`, respectively.
