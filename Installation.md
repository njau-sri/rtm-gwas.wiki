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

# macOS High Sierra

[build-mac.sh](build-mac.sh)

```shell

#!/bin/bash

TOP=$(pwd)

BINDIR=rtm-gwas-mac

LIB=/usr/local/lib
LIBGFORTRAN=${LIB}/libgfortran.a
LIBQUADMATH=${LIB}/libquadmath.a
LIBGCC=${LIB}/gcc/x86_64-apple-darwin17.5.0/8.1.0/libgcc.a

rm -rf snpldb
git clone https://github.com/njau-sri/snpldb.git

rm -rf gsc
git clone https://github.com/njau-sri/gsc.git

rm -rf assoc
git clone https://github.com/njau-sri/assoc.git

rm -rf rtm-gwas
git clone https://github.com/njau-sri/rtm-gwas.git

cd ${TOP}/snpldb
g++ *.cpp -o snpldb -O2 -std=c++11

cd ${TOP}/gsc
g++ *.cpp -o gsc -O2 -std=c++11 -llapack -lrefblas $LIBGFORTRAN $LIBQUADMATH $LIBGCC

cd ${TOP}/assoc
g++ *.cpp -o assoc -O2 -std=c++11 -lopenblas $LIBGFORTRAN $LIBQUADMATH $LIBGCC

cd ${TOP}/rtm-gwas
export PATH="/usr/local/opt/qt/bin:$PATH"
export LDFLAGS="-L/usr/local/opt/qt/lib"
export CPPFLAGS="-I/usr/local/opt/qt/include"
qmake
make
macdeployqt rtm-gwas.app

cd ${TOP}
rm -rf $BINDIR
mkdir $BINDIR
cp -r ${TOP}/rtm-gwas/rtm-gwas.app ${BINDIR}/
cp ${TOP}/snpldb/snpldb ${BINDIR}/rtm-gwas.app/Contents/MacOS
cp ${TOP}/gsc/gsc ${BINDIR}/rtm-gwas.app/Contents/MacOS
cp ${TOP}/assoc/assoc ${BINDIR}/rtm-gwas.app/Contents/MacOS
tar zcf ${BINDIR}.tar.gz ${BINDIR}

```
