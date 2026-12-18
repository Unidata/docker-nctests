#!/bin/bash
#####
# Script to run abi comparison tools.
#####

set -e

trap "echo TRAPed signal" HUP INT QUIT KILL TERM

if [ "x$HELP" != "x" ]; then
    cat README.md
    exit
fi

if [ ! -d "/output" ]; then
    cat README.md
    exit
fi

if [ "x$OLDVER" == "x" ]; then
    cat README.md
    exit
fi

if [ "x$NEWVER" == "x" ]; then
    cat README.md
    exit
fi


TOPDIR=$(pwd)
OLDBUILD="build-$OLDVER"
NEWBUILD="build-$NEWVER"

TDIR="netcdf-cxx4"

export NCVER=v4.10.1
git clone https://github.com/Unidata/netcdf-c && cd netcdf-c && git checkout ${NCVER} && mkdir build && cd build && cmake .. -DENABLE_TESTS=OFF -DCMAKE_INSTALL_PREFIX=/usr && make -j 100 && sudo make install
##
# End install netCDF-C
##

git clone http://github.com/Unidata/netcdf-cxx4 $TDIR
cd $TDIR
mkdir $OLDBUILD
mkdir $NEWBUILD

pushd $OLDBUILD
git checkout $OLDVER
cmake .. -DCMAKE_CXX_FLAGS="-g -Og" -DENABLE_TESTS=OFF
make -j 4
abi-dumper cxx4/libnetcdf-cxx4.so -o /output/ABI-CXX-$OLDVER.dump -lver $OLDVER
git reset --hard
popd

pushd $NEWBUILD
git checkout $NEWVER
cmake .. -DCMAKE_C_FLAGS="-g -Og" -DENABLE_TESTS=OFF
make -j 4
abi-dumper cxx4/libnetcdf-cxx4.so -o /output/ABI-CXX-$NEWVER.dump -lver $NEWVER
popd

cd /output
abi-compliance-checker -l libnetcdf-cxx4 -old ABI-CXX-$OLDVER.dump -new ABI-CXX-$NEWVER.dump

echo "Finished."
