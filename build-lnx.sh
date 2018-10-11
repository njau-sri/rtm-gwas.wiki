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
