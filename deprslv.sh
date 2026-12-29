#!/bin/sh

LIST_DIR=.deplist
if [ ! -d ${LIST_DIR} ]; then
    mkdir ${LIST_DIR}
fi;

if [ -d ${LIST_DIR} ] ; then
    listfile_name0=${1##*/}
    listfile_name=${listfile_name0%.*}.list
    if [ ! -f ${LIST_DIR}/${listfile_name} ] ; then
        echo generate "${LIST_DIR}/${listfile_name}"
        echo "$1" > "${LIST_DIR}/${listfile_name}"
        for file in $( ldd "$1" | perl ldd_filter.pl | sed "s/\r//" ) ; do
            ./deprslv.sh "$file"
        done
    fi;
fi;
