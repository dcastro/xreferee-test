#!/usr/bin/env bash

set -e # exit on error
set -u # error on undefined var
set -x # print commands
set -o pipefail # exit on command pipe failure

# This file is meant to live in the index only, not the working tree, so we delete it (but don't stage the deletion).
rm -f tracked-not-ignored-index-only.md

# This file is meant to live in the working tree only, not the index.
echo '@(ref:broken)' > untracked-not-ignored.md

# This file is meant to live in the working tree only, not the index, and is ignored.
echo '@(ref:broken)' > untracked-ignored.md

# This reference is meant to live in the index only, not the working tree. So we remove this line from the file, but don't stage it.
grep --invert-match '@(ref:broken-index-only)' tracked-not-ignored.md > tracked-not-ignored.md.tmp
mv tracked-not-ignored.md.tmp tracked-not-ignored.md
# This reference is meant to live in the working tree only, not the index. So we add this line to the file, but don't stage it.
echo '@(ref:broken-working-tree-only)' >> tracked-not-ignored.md
