# RTM-GWAS

Please do not hesitate to contact us if you have any questions when using RTM-GWAS.

* Jianbo He hjbxyz@gmail.com
* Junyi Gai sri@njau.edu.cn

### Citation

* Jianbo He, Shan Meng, Tuanjie Zhao, Guangnan Xing, Shouping Yang, Yan Li, Rongzhan Guan, Jiangjie Lu, Yufeng Wang, Qiuju Xia, Bing Yang, Junyi Gai, An innovative procedure of genome-wide association analysis fits studies on germplasm population and plant breeding, Theor Appl Genet, 2017, 130: 2327-2343. doi: [10.1007/s00122-017-2962-9](https://doi.org/10.1007/s00122-017-2962-9)

_Application to Nested Association Mapping (NAM) population_

* Shuguang Li, Yongce Cao, Jianbo He, Tuanjie Zhao, Junyi Gai, Detecting the QTL-allele system conferring flowering date in a nested association mapping population of soybean using a novel procedure, Theor Appl Genet, 2017, 130:2297-2314. doi: [10.1007/s00122-017-2960-y](https://doi.org/10.1007/s00122-017-2960-y)

_Application to Recombinant Inbred Line (RIL) population_

* Liyuan Pan, Jianbo He, Tuanjie Zhao, Guangnan Xing, Yufeng Wang, Deyue Yu, Shouyi Chen, Junyi Gai, Powerful and efficient QTL detection of flowering date in a soybean RIL population using the novel restricted two-stage multi-locus GWAS procedure, Theor Appl Genet, 2018, 131:2581-2599. doi: [10.1007/s00122-018-3174-7](https://doi.org/10.1007/s00122-018-3174-7)

_Application to Genetic Dissection of QTL-Environment Interaction (QEI)_

* Mueen Alam Khan, Fei Tong, Wubin Wang, Jianbo He, Tuanjie Zhao, Junyi Gai, Analysis of QTL–allele system conferring drought tolerance at seedling stage in a nested association mapping population of soybean [Glycine max (L.) Merr.] using a novel GWAS procedure, Planta, 2018, 248:947-962. doi: [10.1007/s00425-018-2952-4](https://doi.org/10.1007/s00425-018-2952-4)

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

## The RTM-GWAS procedure

Step 1: [Construct SNPLDBs from genome-wide SNPs](SNP-Linkage-Disequilibrium-Block-(SNPLDB))

Step 2: [Compute eigenvectors of SNPLDB GSC matrix](Genetic-Similarity-Coefficient-(GSC))

Step 3: [Perform association analysis using multi-locus multi-allele model](Multi-Locus-Association-Analysis-(ASSOC))
