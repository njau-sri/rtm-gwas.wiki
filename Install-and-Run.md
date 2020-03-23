## Install

RTM-GWAS runs on Linux, Windows, and macOS. The pre-built binaries can be downloaded from <https://github.com/njau-sri/rtm-gwas/releases>.

To build RTM-GWAS from source, a modern C and C++ compiler with C11 and C++11 support is required. RTM-GWAS consists of four modules.

* **rtm-gwas-snpldb**, the SNP linkage disequilibrium block module (SNPLDB)

* **rtm-gwas-gsc**, the genetic similarity coefficient (GSC) module for computing the GSC matrix and its eigenvectors based on genome-wide molecular markers

* **rtm-gwas-assoc**, the association analysis module (ASSOC) for association test using restricted two-stage multi-locus multi-allele model

* **rtm-gwas-gui**, the graphical user interface module (GUI)

[LAPACK](http://www.netlib.org/lapack/) and [Boost](https://www.boost.org/) libraries are required to built GSC and ASSOC modules, and [Qt](https://wiki.qt.io/Main) is required to build GUI module.

Please check the building script [build.sh](https://github.com/njau-sri/rtm-gwas/blob/master/build.sh) and [compiling environment guide](https://github.com/njau-sri/rtm-gwas/blob/master/env.md) in this repository for more details.

First, download the source

    git clone https://github.com/njau-sri/rtm-gwas.git
    cd rtm-gwas

or [rtm-gwas-master.zip](https://github.com/njau-sri/rtm-gwas/archive/master.zip)

    unzip rtm-gwas-master.zip
    cd rtm-gwas-master

Then type in terminal

    ./build.sh

On successful, built binaries will be in folder `bin`.

## Run

RTM-GWAS runs both with graphical user interface (GUI) and command-line interface (CLI).

### RTM-GWAS GUI

Execute the GUI program `rtm-was-gui`.

![rtm-gwas-gui.png](img/main.png)

On Linux, the Qt runtime library is required. If `rtm-was-gui` cannot be launched, it means that the Qt runtime have not been installed. Then you need to install the library from the system terminal. For example,

**Version 2019.2 and later**

- Ubuntu/Debian: `sudo apt install libqt5widgets5`

- Fedora/CentOS: `sudo yum install qt5-qtbase-gui`

**Version 2019.1 and earlier**

- Ubuntu/Debian: `sudo apt install libqtgui4`

- Fedora/CentOS: `sudo yum install qt-x11`

### RTM-GWAS CLI

First, open `Command Prompt` on Windows or `Terminal` on Linux/macOS, then execute each module binary `rtm-gwas-snpldb`, `rtm-gwas-gsc`, `rtm-gwas-assoc`, respectively.
