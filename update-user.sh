#!/bin/sh
# usage: ./update-user.sh newname   Rewrites the GitHub username in config.js and the static links in index.html.
# sed -i.bak works with both macOS (BSD) and Linux (GNU) sed; the backups are removed straight after.
set -e; old=$(sed -n "s/.*githubUser:'\([^']*\)'.*/\1/p" config.js); [ -n "$1" ]
sed -i.bak "s#githubUser:'$old'#githubUser:'$1'#" config.js; sed -i.bak "s#github.com/$old#github.com/$1#g" index.html
rm -f config.js.bak index.html.bak; echo "$old -> $1"
