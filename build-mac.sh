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
