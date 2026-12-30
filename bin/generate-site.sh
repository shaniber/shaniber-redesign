#!/usr/bin/env bash

###
# Include the good old bash functions library
if [ -f "$(pwd)/lib/bash-functions-library/bash-functions-lib.sh" ] ; then
  source "$(pwd)/lib/bash-functions-library/bash-functions-lib.sh"
else
  echo "Could not find the functions library. Check your path, make sure that"
  echo "  it has been cloned to the lib/bash-functions-library directory."
  echo "  And for crying out loud, clean your room already."
  exit 1
fi

### 
# Include the parse_yaml library
if [ -f "$(pwd)/lib/parse_yaml/src/parse_yaml.sh"] ; then 
  source "$(pwd)/lib/parse_yaml/src/parse_yaml.sh"
else
  echo "Could not find parse_yaml. Check your path, and make sure that it has"
  echo "  been cloned into the lib/parse_yaml directory."
  echo "  And for crying out loud, change the cat litter."
  exit 1
fi

###
# File paths

script_path="$(dirname -- $(readlink -f -- ${0}))"
if [[ "$script_readlink_dir" =~ "bin" ]] ; then
    base_path="$(echo ${script_readlink_dir} | sed 's#/bin##')"
else
    echo "I'm not being run from a familiar location."
    base_path="undefined"
    exit 1
fi

site_pages="${base_path}/pages"
site_includes="${base_path}/includes"
site_output="${base_path}/generated"
site_templates="${base_path}/templates"

site_config="${base_path}/config.yaml"

## Usage.
function util::usage () {
  util::print "\nUsage: generate-site.sh \n"
}

## Check for script tool requirements.
function util::confirm_requirements () {
  util::debug "Checking script requirements."
  # No script requirements yet...
}

# Get the last generated time from $site_output/latest.
# Check if the $site_templates have changed since last generated time.
# Create new $site_output/YYYY-MM-DD-HH-MM-SS.
# For each page in $site_pages.
#   If templates have changed, then generate a new page.
#   else if page has changed, generate a new page.
#        else copy old page.
# Link $site_output/YYYY-MM-DD-HH-MM-SS/i to $site_includes.
# Link $site_output/YYYY-MM-DD-HH-MM-SS/... to $site_static/*.
# Copy $site_output/latest to $site_output/previous.
# Update $site_output/latest with YYYY-MM-DD-HH-MM-SS.
# Remove all but latest $backup_number of generated sites in $site_output.
# Party. 
