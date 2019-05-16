## Install

RTM-GWAS runs on Linux, Windows, and macOS. The pre-built binaries can be downloaded from <https://github.com/njau-sri/rtm-gwas/releases>.

If the pre-built binaries are not preferred, please check the [Installation Guide](https://github.com/njau-sri/rtm-gwas/wiki/Installation) for information about building RTM-GWAS from source.

RTM-GWAS consists of four modules which are separated into different repositories. This repository contains only the building scripts.

- [rtm-gwas-snpldb](https://github.com/njau-sri/rtm-gwas-snpldb): the SNPLDB module for SNP linkage disequilibrium blocks construction

- [rtm-gwas-gsc](https://github.com/njau-sri/rtm-gwas-gsc): the genetic similarity coefficient (GSC) module for computing the GSC matrix and its eigenvectors based on genome-wide SNPLDBs

- [rtm-gwas-assoc](https://github.com/njau-sri/rtm-gwas-assoc): the association analysis module for association test using restricted two-stage multi-locus multi-allele model

- [rtm-gwas-gui](https://github.com/njau-sri/rtm-gwas-gui): the graphical user interface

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
