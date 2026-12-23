#!/bin/bash
# Vergroot in ladingen en zet het resultaat klaar als git bundle in /data/out.bundle.
# De server heeft geen GitHub-rechten: relay.sh (op een pc met toegang) haalt de bundle op
# en pusht. De server wacht daar niet op en werkt door.
repo=https://github.com/KUL-Industriele-ingenieurs/Samenvattingen-Ku-leuven-Industriele-ingenieurs.git
branch=bot/figuren-vergroten
export GIT_AUTHOR_NAME="figuren-bot" GIT_AUTHOR_EMAIL="41898282+github-actions[bot]@users.noreply.github.com"
export GIT_COMMITTER_NAME="$GIT_AUTHOR_NAME" GIT_COMMITTER_EMAIL="$GIT_AUTHOR_EMAIL"

until [ -d /data/repo/.git ]; do
    rm -rf /data/repo
    git clone -q --depth 1 -b MAIN "$repo" /data/repo || sleep 600
done
cd /data/repo || exit 1
git rev-parse -q --verify refs/figuren/base >/dev/null || { git update-ref refs/figuren/base HEAD; git checkout -qB "$branch"; }

while :; do
    git rebase --abort 2>/dev/null; git checkout -qf "$branch" && git clean -qfd
    git fetch -q --depth 1 origin MAIN || { sleep 600; continue; }
    # Wat al gemerged is valt door de rebase weg. --onto overleeft ook een herschreven geschiedenis.
    if ! git rebase -q -X theirs --onto FETCH_HEAD refs/figuren/base "$branch"; then
        git rebase --abort; git reset -q --hard FETCH_HEAD
    fi
    git update-ref refs/figuren/base FETCH_HEAD

    python3 scripts/enhance-images.py --upscaler /opt/esr/realesrgan-ncnn-vulkan --limit "${LIMIT:-40}"
    # Zelfde instellingen als optimize-png.yml, zodat die niet nog een versie toevoegt.
    git diff --name-only -z -- '*.png' | xargs -0 -r oxipng -q -o max --strip safe
    git add -u
    changed=1
    git diff --staged --quiet && changed=0 || git commit -qm "figuren: wazige afbeeldingen 2x vergroot"

    if [ "$(git rev-list --count refs/figuren/base.."$branch")" -gt 0 ]; then
        git bundle create -q /data/out.tmp refs/figuren/base.."$branch" && chmod 644 /data/out.tmp && mv /data/out.tmp /data/out.bundle
    else
        rm -f /data/out.bundle
    fi
    [ "$changed" = 1 ] || { echo "niets te doen, over 1 uur opnieuw"; sleep 1h; }
done
