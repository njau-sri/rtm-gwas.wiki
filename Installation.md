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

BINDIR=rtm-gwas-lnx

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
rm -rf $BINDIR
mkdir $BINDIR
cp ${TOP}/snpldb/snpldb ${BINDIR}/
cp ${TOP}/gsc/gsc ${BINDIR}/
cp ${TOP}/assoc/assoc ${BINDIR}/
cp ${TOP}/rtm-gwas/rtm-gwas ${BINDIR}/
tar zcf ${BINDIR}.tar.gz ${BINDIR}

```

# Windows - CentOS 7

[build-win.sh](build-win.sh)

```shell

#!/bin/bash

TOP=$(pwd)

BINDIR=rtm-gwas-win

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
${CROSS}strip -s release/rtm-gwas.exe

cd ${TOP}
rm -rf $BINDIR
mkdir $BINDIR
cp ${TOP}/snpldb/snpldb.exe ${BINDIR}/
cp ${TOP}/gsc/gsc.exe ${BINDIR}/
cp ${TOP}/assoc/assoc.exe ${BINDIR}/
cp ${TOP}/rtm-gwas/release/rtm-gwas.exe ${BINDIR}/
tar zcf ${BINDIR}.tar.gz ${BINDIR}

```

# Windows - MSYS2



# Mac OS X


