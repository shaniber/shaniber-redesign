#!/usr/bin/env bash

script_basename="$(basename -- ${0})"
script_dirname="$(dirname -- ${0})"
script_readlink="$(readlink -f -- ${0})"
script_readlink_dir="$(dirname -- $(readlink -f -- ${0}))"
#base_path=$(echo ${script_readlink_dir} | rev | cut -d'/' -f4- | rev)
if [[ "$script_readlink_dir" =~ "bin" ]] ; then 
    echo "Got some /bin."
    base_path="$(echo ${script_readlink_dir} | sed 's#/bin##')"
else 
    echo "I don't know where we're at."
    base_path="undefined"
fi

echo "script_basename: ${script_basename}"
echo "script_dirname:  ${script_dirname}"
echo "script_readlink: ${script_readlink}"
echo "just you know:   ${script_readlink_dir}"
echo "base_path:       ${base_path}"

echo

