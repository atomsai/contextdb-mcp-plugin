#!/bin/sh
# The Claude plugin in contextdb/ ships copies of the skills, license, notice and icon, because Claude's directory
# reads only that folder. This fails when a copy drifts from the original.
set -e
cd "$(dirname "$0")/.."
diff -r skills contextdb/skills
cmp LICENSE contextdb/LICENSE
cmp NOTICE contextdb/NOTICE
cmp assets/contextdb-icon.png contextdb/assets/icon.png
echo "contextdb/ matches skills/, LICENSE, NOTICE and the icon."
