The pre-built binaries and sample data can be directly downloaded from https://github.com/njau-sri/rtm-gwas/releases. 

To build RTM-GWAS from source, please check the script file `build.sh` for more information.

### Required libraries

* BLAS/LAPACK

* OpenBLAS

* Boost

# Linux - CentOS 7

[build-lnx.sh](build-lnx.sh)

```shell

#!/bin/bash

TOP=$(pwd)

rm -rf snpldb
git clone https://github.com/njau-sri/snpldb.git

rm -rf gsc
git clone https://github.com/njau-sri/gsc.git

rm -rf assoc
git clone https://github.com/njau-sri/assoc.git

rm -rf rtm-gwas
git clone https://github.com/njau-sri/rtm-gwas.git

cd ${TOP}/snpldb
g++ *.cpp -o snpldb -s -O2 -std=c++11 -static

cd ${TOP}/gsc
g++ *.cpp -o gsc -s -O2 -std=c++11 -static -llapack -lblas -lgfortran -lquadmath

cd ${TOP}/assoc
g++ *.cpp -o assoc -s -O2 -std=c++11 -static -lopenblas -lgfortran -lquadmath -lpthread

cd ${TOP}/rtm-gwas
qmake-qt4
make
strip -s rtm-gwas

cd ${TOP}
mkdir rtm-gwas-bin
cp ${TOP}/snpldb/snpldb rtm-gwas-bin/
cp ${TOP}/gsc/gsc rtm-gwas-bin/
cp ${TOP}/assoc/assoc rtm-gwas-bin/
cp ${TOP}/rtm-gwas/rtm-gwas rtm-gwas-bin/
tar zcf rtm-gwas-bin.tar.gz rtm-gwas-bin

```

# Windows - CentOS 7

[build-win.sh](build-win.sh)

```shell

#!/bin/bash

TOP=$(pwd)

# CROSS=i686-w64-mingw32-
CROSS=x86_64-w64-mingw32-

rm -rf snpldb
git clone https://github.com/njau-sri/snpldb.git

rm -rf gsc
git clone https://github.com/njau-sri/gsc.git

rm -rf assoc
git clone https://github.com/njau-sri/assoc.git

rm -rf rtm-gwas
git clone https://github.com/njau-sri/rtm-gwas.git

cd ${TOP}/snpldb
${CROSS}g++ *.cpp -o snpldb.exe -s -O2 -std=c++11 -static

cd ${TOP}/gsc
${CROSS}g++ *.cpp -o gsc.exe -s -O2 -std=c++11 -static -llapack -lrefblas -lgfortran -lquadmath

cd ${TOP}/assoc
${CROSS}g++ *.cpp -o assoc.exe -s -O2 -std=c++11 -static -lopenblas -lgfortran -lquadmath

cd ${TOP}/rtm-gwas
${CROSS}qmake-qt4
make release
${CROSS}strip -s rtm-gwas.exe

cd ${TOP}
mkdir rtm-gwas-bin
cp ${TOP}/snpldb/snpldb.exe rtm-gwas-bin/
cp ${TOP}/gsc/gsc.exe rtm-gwas-bin/
cp ${TOP}/assoc/assoc.exe rtm-gwas-bin/
cp ${TOP}/rtm-gwas/rtm-gwas.exe rtm-gwas-bin/
tar zcf rtm-gwas-bin.tar.gz rtm-gwas-bin

```

# Mac OS X
