#!/bin/bash
#
# Hal Pomeranz (hrpomeranz@gmail.com) - 2025-09-05
# Distributed under Creative Commons Atribution-ShareAlike 4.0
#
# Usage: awsfilestream.sh <s3url> <filepattern> [<resumepattern>]
#

s3url=$1
filepat=$2
resumeitem=$3

[[ -n "$resumeitem" ]] && skip=1 || skip=0
aws s3 ls "$s3url" | awk "/$filepat/ {print \$NF}" |
    while read file; do
	[[ $skip -gt 0 && -n "$resumeitem" && "$file" == "$resumeitem" ]] && skip=0
	[[ $skip -eq 0 ]] || continue
	aws s3 cp "$s3url$file" -
    done

