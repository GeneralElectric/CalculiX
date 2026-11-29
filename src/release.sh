#!/bin/sh
#####################################################################################
# Name:          release.sh
# Description:   CalculiX binary package creation script for MINGW
# Author:        Cesare Guardino
# Last modified: 29 November 2026
#
# Copyright (C) 2016 General Electric Company
# Copyright (C) 2022-2026 Cesare Guardino
#####################################################################################

cd ${0%/*} || exit 1    # run from this directory

download() {
    file=$1
    url=$2
    destination=$CALCULIX_HOME/downloads/$file

    if [ -s "$destination" ] ; then
        echo "Using already existing file $destination"
    else
        if ! command -v curl > /dev/null 2>&1 ; then
            echo "*** ERROR: curl is required to download release files." >&2
            return 1
        fi

        if ! curl --fail --location --retry 3 --output "$destination" "$url" ; then
            rm -f "$destination"
            return 1
        fi

        if [ ! -s "$destination" ] ; then
            echo "*** ERROR: Downloaded file is empty: $destination" >&2
            rm -f "$destination"
            return 1
        fi
    fi
}

verify_sha256() {
    expected=$1
    file=$2

    if ! echo "$expected  $file" | sha256sum -c - ; then
        echo "*** ERROR: SHA-256 verification failed for $file" >&2
        return 1
    fi
}

check_tool_version() {
    executable=$1
    expected=$2
    actual=$("$executable" --version 2>&1 | head -n 1)

    if [ "$actual" != "$expected" ] ; then
        echo "*** ERROR: $executable version mismatch." >&2
        echo "    Expected: $expected" >&2
        echo "    Found:    $actual" >&2
        return 1
    fi
}

check_release_environment() {
    if [ ! "$GIT_HOME" ] || [ ! "$MSYS_HOME" ] || [ ! "$MINGW_HOME" ] ; then
        echo "*** ERROR: GIT_HOME, MSYS_HOME and MINGW_HOME must be set." >&2
        return 1
    fi

    if [ "$MSYS_HOME" != "$GIT_HOME/usr" ] ; then
        echo "*** ERROR: MSYS_HOME must be the usr directory under GIT_HOME." >&2
        return 1
    fi

    if [ "$("$GIT_HOME/cmd/git.exe" --version 2>&1)" != "git version 2.28.0.windows.1" ] ; then
        echo "*** ERROR: Release packaging requires Git for Windows 2.28.0." >&2
        return 1
    fi

    if [ "$(uname -r)" != "3.1.6-340.x86_64" ] ; then
        echo "*** ERROR: Release packaging requires the MSYS runtime 3.1.6-340." >&2
        return 1
    fi

    if [ "$("$MINGW_HOME/bin/gcc.exe" -dumpversion 2>&1)" != "4.8.2" ] || \
       [ "$("$MINGW_HOME/bin/gfortran.exe" -dumpversion 2>&1)" != "4.8.2" ] ; then
        echo "*** ERROR: Release packaging requires MinGW-w64 GCC and GFortran 4.8.2." >&2
        return 1
    fi

    check_tool_version "$MSYS_HOME/bin/rm.exe" "rm (GNU coreutils) 8.32" || return 1
    check_tool_version "$MSYS_HOME/bin/tail.exe" "tail (GNU coreutils) 8.32" || return 1
    check_tool_version "$MSYS_HOME/bin/tee.exe" "tee (GNU coreutils) 8.32" || return 1
    check_tool_version "$MSYS_HOME/bin/unix2dos.exe" "unix2dos 7.4.1 (2019-09-24)" || return 1

    BUILD_INFO_LOG=$CALCULIX_HOME/x64/install/buildInfo.log
    if [ ! -f "$BUILD_INFO_LOG" ] || \
       ! grep -Fq "CGX        :  $CGX_VERSION" "$BUILD_INFO_LOG" || \
       ! grep -Fq "CCX        :  $CCX_VERSION" "$BUILD_INFO_LOG" || \
       ! grep -F "GCC        :" "$BUILD_INFO_LOG" | grep -q "4.8.2" || \
       ! grep -F "GFortran   :" "$BUILD_INFO_LOG" | grep -q "4.8.2" ; then
        echo "*** ERROR: Installed binaries were not built with the requested CalculiX and MinGW versions." >&2
        return 1
    fi
}

mkchk() {
    dir=$1

    if [ ! -d $dir ] ; then
        mkdir $dir
    fi
}

create_package() {
    PACKAGE_DIR=$1
    TYPE=$2

    echo ""

    PACKAGE_FILE=$PACKAGE_DIR.$TYPE
    if [ -f $PACKAGE_FILE ] ; then
        echo "Removing previous $PACKAGE_FILE ..."
        rm -f $PACKAGE_FILE
    fi

    echo "Creating $PACKAGE_FILE ..."
    7z -t$TYPE a $PACKAGE_FILE $PACKAGE_DIR
    
    if [ -f $PACKAGE_FILE ] ; then
        echo "Successfully created $PACKAGE_FILE"
    else
        echo "Failed to create $PACKAGE_FILE"
    fi
}

get_args() {
    if [ $1 ] ; then
        CGX_VERSION=$1
    else
        echo "*** ERROR: Please specify the version of CalculiX CGX (pre/post) to build (eg. 2.10)"
        exit 1
    fi

    if [ $2 ] ; then
        CCX_VERSION=$2
    else
        echo "*** ERROR: Please specify the version of CalculiX CCX (solver) to build (eg. 2.10)"
        exit 1
    fi

    if [ $3 ] ; then
        PATCH=$3
        echo "*** WARNING: Using tag '$PATCH' instead of default"
    else
        PATCH=0
    fi
}

echo
echo "=========== CALCULIX STAND-ALONE PACKAGE CREATION SCRIPT FOR WINDOWS ==========="

ARCH="x64"

CALCULIX_HOME=$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )
get_args $*
check_release_environment || exit 1

if [ ! -d "$CALCULIX_HOME/x64/patches/CalculiX/ccx_$CCX_VERSION" ] || \
   [ ! -d "$CALCULIX_HOME/x64/patches/CalculiX/cgx_$CGX_VERSION" ] ; then
    echo "*** ERROR: Matching CCX and CGX build patches are required to package source." >&2
    exit 1
fi

RELEASE_DIR=$CALCULIX_HOME/releasePackages
if [ ! -d $RELEASE_DIR ] ; then
    echo "Creating $RELEASE_DIR ..."
    mkdir $RELEASE_DIR
fi

PACKAGE_DIR=$RELEASE_DIR/CalculiX-$CCX_VERSION.$PATCH-win-$ARCH
if [ -d $PACKAGE_DIR ] ; then
    echo "Removing previous $PACKAGE_DIR ..."
    rm -rf $PACKAGE_DIR
fi
echo "Creating $PACKAGE_DIR ..."
mkdir $PACKAGE_DIR

echo "Download missing packages ..."
mkchk $CALCULIX_HOME/downloads
download ccx_${CCX_VERSION}.pdf http://www.dhondt.de/ccx_${CCX_VERSION}.pdf || exit 1
download cgx_${CGX_VERSION}.pdf http://www.dhondt.de/cgx_${CGX_VERSION}.pdf || exit 1
download cgx_${CGX_VERSION}.exa.tar.bz2 http://www.dhondt.de/cgx_${CGX_VERSION}.exa.tar.bz2 || exit 1
download ccx_${CCX_VERSION}.src.tar.bz2 http://www.dhondt.de/ccx_${CCX_VERSION}.src.tar.bz2 || exit 1
download cgx_${CGX_VERSION}.all.tar.bz2 http://www.dhondt.de/cgx_${CGX_VERSION}.all.tar.bz2 || exit 1
download coreutils-8.32.tar.xz https://ftp.gnu.org/gnu/coreutils/coreutils-8.32.tar.xz || exit 1
download PKGBUILD-coreutils-8.32 https://raw.githubusercontent.com/msys2/MSYS2-packages/371a46498f5be2428994eb1b93760e61aec714f7/coreutils/PKGBUILD || exit 1
download 001-coreutils-8.30.patch https://raw.githubusercontent.com/msys2/MSYS2-packages/371a46498f5be2428994eb1b93760e61aec714f7/coreutils/001-coreutils-8.30.patch || exit 1
verify_sha256 4458d8de7849df44ccab15e16b1548b285224dbba5f08fac070c1c0e0bcc4cfa $CALCULIX_HOME/downloads/coreutils-8.32.tar.xz || exit 1
verify_sha256 467bde24da0ccea48260f58d3c94a84de4e027ab598a926003642f791da47ca2 $CALCULIX_HOME/downloads/001-coreutils-8.30.patch || exit 1

echo "Copying files to package directory ..."
cp -rp $CALCULIX_HOME/$ARCH/install $PACKAGE_DIR/bin
cp -rp $CALCULIX_HOME/etc $PACKAGE_DIR
rm -f $PACKAGE_DIR/etc/bashrc.mingw
mkdir $PACKAGE_DIR/doc
cp -p $CALCULIX_HOME/doc/README.txt $PACKAGE_DIR/README.txt
cp -p $CALCULIX_HOME/doc/THIRD_PARTY_NOTICES.md $PACKAGE_DIR/doc || exit 1
cp -rp $CALCULIX_HOME/doc/licenses $PACKAGE_DIR/doc || exit 1
cp -p $CALCULIX_HOME/downloads/ccx_${CCX_VERSION}.pdf $PACKAGE_DIR/doc || exit 1
cp -p $CALCULIX_HOME/downloads/cgx_${CGX_VERSION}.pdf $PACKAGE_DIR/doc || exit 1
cp -p $CALCULIX_HOME/downloads/cgx_${CGX_VERSION}.exa.tar.bz2 $PACKAGE_DIR/doc || exit 1
mkdir $PACKAGE_DIR/doc/sources
mkdir $PACKAGE_DIR/doc/sources/patches
cp -p $CALCULIX_HOME/downloads/ccx_${CCX_VERSION}.src.tar.bz2 $PACKAGE_DIR/doc/sources || exit 1
cp -p $CALCULIX_HOME/downloads/cgx_${CGX_VERSION}.all.tar.bz2 $PACKAGE_DIR/doc/sources || exit 1
cp -rp $CALCULIX_HOME/x64/patches/CalculiX/ccx_${CCX_VERSION} $PACKAGE_DIR/doc/sources/patches || exit 1
cp -rp $CALCULIX_HOME/x64/patches/CalculiX/cgx_${CGX_VERSION} $PACKAGE_DIR/doc/sources/patches || exit 1

echo "Copying required MSYS files ..."
mkdir $PACKAGE_DIR/utils
cp -p $MSYS_HOME/bin/msys-2.0.dll $PACKAGE_DIR/utils
cp -p $MSYS_HOME/bin/msys-iconv-2.dll $PACKAGE_DIR/utils
cp -p $MSYS_HOME/bin/msys-intl-8.dll $PACKAGE_DIR/utils
cp -p $MSYS_HOME/bin/rm.exe $PACKAGE_DIR/utils
cp -p $MSYS_HOME/bin/tail.exe $PACKAGE_DIR/utils
cp -p $MSYS_HOME/bin/tee.exe $PACKAGE_DIR/utils
cp -p $MSYS_HOME/bin/unix2dos.exe $PACKAGE_DIR/utils
mkdir $PACKAGE_DIR/utils/sources
cp -p $CALCULIX_HOME/downloads/coreutils-8.32.tar.xz $PACKAGE_DIR/utils/sources || exit 1
cp -p $CALCULIX_HOME/downloads/PKGBUILD-coreutils-8.32 $PACKAGE_DIR/utils/sources || exit 1
cp -p $CALCULIX_HOME/downloads/001-coreutils-8.30.patch $PACKAGE_DIR/utils/sources || exit 1
cp -p $CALCULIX_HOME/downloads/pthreads-w32-2-9-1-release.zip $PACKAGE_DIR/utils/sources || exit 1
cp -p $CALCULIX_HOME/x64/patches/pthreads-w32-2-9-1-release/Pre-built.2/include/sched.h $PACKAGE_DIR/utils/sources/pthreads-w32-2-9-1-release-sched.h || exit 1

echo "Adding packaging information ..."
PACKAGE_INFO_LOG=$PACKAGE_DIR/etc/packageInfo.log
touch $PACKAGE_INFO_LOG
MSYS_VERSION=$(uname -r)
GCC_VERSION=$("$MINGW_HOME/bin/gcc.exe" -dumpversion)
GFORTRAN_VERSION=$("$MINGW_HOME/bin/gfortran.exe" -dumpversion)
echo "Package creation date : " `date` >> $PACKAGE_INFO_LOG
echo "CGX                   :  $CGX_VERSION" >> $PACKAGE_INFO_LOG
echo "CCX                   :  $CCX_VERSION" >> $PACKAGE_INFO_LOG
echo "Git for Windows       :  2.28.0" >> $PACKAGE_INFO_LOG
echo "MSYS runtime          : $MSYS_VERSION" >> $PACKAGE_INFO_LOG
echo "MinGW-w64 GCC         : $GCC_VERSION" >> $PACKAGE_INFO_LOG
echo "MinGW-w64 GFortran    : $GFORTRAN_VERSION" >> $PACKAGE_INFO_LOG
echo "GNU Coreutils         :  8.32" >> $PACKAGE_INFO_LOG
echo "dos2unix              :  7.4.1" >> $PACKAGE_INFO_LOG
"$MSYS_HOME/bin/unix2dos.exe" $PACKAGE_INFO_LOG

echo "Creating archives ..."
create_package $PACKAGE_DIR zip
create_package $PACKAGE_DIR 7z

echo "Removing package directory ..."
rm -rf $PACKAGE_DIR

echo "All done!"
