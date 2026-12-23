#!/bin/bash
# Per ronde: MAIN ophalen, een lading figuren vergroten, naar bot/figuren-vergroten pushen
# (bot-figuren-pr.yml maakt de PR en zet die in de merge queue) en op de merge wachten.
repo=git@github.com:KUL-Industriele-ingenieurs/Samenvattingen-Ku-leuven-Industriele-ingenieurs.git
branch=bot/figuren-vergroten
export GIT_SSH_COMMAND="ssh -i /data/key -o UserKnownHostsFile=/data/known_hosts -o StrictHostKeyChecking=accept-new"
export GIT_AUTHOR_NAME="figuren-bot" GIT_AUTHOR_EMAIL="41898282+github-actions[bot]@users.noreply.github.com"
export GIT_COMMITTER_NAME="$GIT_AUTHOR_NAME" GIT_COMMITTER_EMAIL="$GIT_AUTHOR_EMAIL"

until [ -d /data/repo/.git ]; do
    rm -rf /data/repo
    git clone -q --depth 1 -b MAIN "$repo" /data/repo || sleep 600
done
cd /data/repo || exit 1

while :; do
    # FETCH_HEAD in plaats van pull: dit overleeft ook een herschreven geschiedenis.
    git fetch -q --depth 1 origin MAIN && git checkout -qfB "$branch" FETCH_HEAD && git clean -qfd || { sleep 600; continue; }
    python3 scripts/enhance-images.py --upscaler /opt/esr/realesrgan-ncnn-vulkan --limit "${LIMIT:-40}"
    # Zelfde instellingen als optimize-png.yml, zodat die niet nog een versie toevoegt.
    git diff --name-only -z -- '*.png' | xargs -0 -r oxipng -q -o max --strip safe
    git add -u
    if git diff --staged --quiet; then
        echo "niets te doen, over 6 uur opnieuw"; sleep 6h; continue
    fi
    git commit -qm "figuren: wazige afbeeldingen 2x vergroot"
    git push -q --force origin "$branch" || { sleep 600; continue; }
    last=$(tail -n 1 scripts/enhance-images.done)
    # Hoogstens 3 uur wachten; bij een conflict bouwt de volgende ronde de branch opnieuw op.
    for _ in $(seq 90); do
        sleep 120
        git fetch -q --depth 1 origin MAIN && git show FETCH_HEAD:scripts/enhance-images.done | grep -qF "$last" && break
    done
done
