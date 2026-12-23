#!/bin/bash
# Draait op een pc met push-rechten (systemd-timer): haalt de bundle van de server op en
# pusht hem naar bot/figuren-vergroten. bot-figuren-pr.yml maakt de PR en merget via de queue.
#   relay.sh <user@server>
set -e
server=$1
branch=bot/figuren-vergroten
url=https://github.com/KUL-Industriele-ingenieurs/Samenvattingen-Ku-leuven-Industriele-ingenieurs.git
dir=${XDG_DATA_HOME:-$HOME/.local/share}/figuren-relay
[ -d "$dir" ] || git clone -q --bare --depth 30 -b MAIN "$url" "$dir"
cd "$dir"
# Er staat nog een PR open: wachten. Bij een conflict overschrijven. Een achtergebleven
# branch van een gemergede PR blokkeert niet.
open=$(gh pr list -R "$url" --head "$branch" --state open --json mergeable \
    --jq 'map(select(.mergeable != "CONFLICTING")) | length')
[ "$open" = 0 ] || exit 0
scp -q -o BatchMode=yes -o ConnectTimeout=15 "$server:/DATA/AppData/figuren/out.bundle" out.bundle || exit 0
git fetch -q --depth 30 origin +MAIN:refs/heads/MAIN
git fetch -q out.bundle "+$branch:refs/heads/$branch"
new=$(comm -23 <(git show "$branch:scripts/enhance-images.done" | sort) <(git show MAIN:scripts/enhance-images.done | sort) | wc -l)
[ "$new" -gt 0 ] || exit 0
git push -q --force origin "$branch"
echo "$new figuren gepusht"
