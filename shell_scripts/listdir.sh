#!/bin/bash
# link to colors for grep: https://misc.flogisoft.com/bash/tip_colors_and_formatting
curr_dir="."
if [ $# -eq 1 ]
    then
	curr_dir="$1"
fi
find $curr_dir -not -path '*/\.*' -type f -print | GREP_COLORS="sl=0;33;49:ms=1;36;49" grep --color=always '^\|[^/]*$'
