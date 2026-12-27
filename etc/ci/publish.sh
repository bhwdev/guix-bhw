#!/bin/sh
# [[id:20261206T093026.537032][publish.sh:1]]
# etc/ci/publish.sh DIRECTORY [CHANNELS]: send the cache host the narinfos
# and nars of the store items listed in DIRECTORY/upload (missing.scm's),
# signed with the key pair in $SIGNING_KEY_PUBLIC and $SIGNING_KEY_PRIVATE
# (files), then DIRECTORY/items, the items it must keep, and CHANNELS, if
# given, the channel list guix pull follows.  guix publish makes the
# narinfos and nars; the host serves them as plain files.  The SSH key is
# $UPLOAD_KEY (a file), the host's key is in $KNOWN_HOSTS (a file).
# An empty DIRECTORY/items, from a run that built nothing, is refused: the
# host deletes what the lists it was last sent do not name.
set -eu
directory=$1
channels=${2:-}
host=guix-cache@192.18.153.23
www=$directory/www
port=8181
[ -s "$directory/items" ] || {
    echo "publish.sh: $directory/items is empty: nothing was built" >&2
    exit 1
}
rm -rf "$www"
mkdir -p "$www"
guix publish --listen=127.0.0.1 --port=$port --compression=zstd:19 \
     --public-key="$SIGNING_KEY_PUBLIC" --private-key="$SIGNING_KEY_PRIVATE" &
publish=$!
trap 'kill $publish' EXIT
until curl -fsS -o "$www/nix-cache-info" http://127.0.0.1:$port/nix-cache-info
do sleep 1; done
while read -r item; do
    hash=$(basename "$item" | cut -c1-32)
    curl -fsS -o "$www/$hash.narinfo" "http://127.0.0.1:$port/$hash.narinfo"
    url=$(sed -n 's/^URL: //p' "$www/$hash.narinfo")
    mkdir -p "$www/$(dirname "$url")"
    curl -fsS -o "$www/$url" "http://127.0.0.1:$port/$url"
done < "$directory/upload"
cp "$directory/items" "$www/items"
[ -z "$channels" ] || cp "$channels" "$www/channels.scm"
tar -C "$www" -cf - . |
    ssh -i "$UPLOAD_KEY" -o UserKnownHostsFile="$KNOWN_HOSTS" \
        -o StrictHostKeyChecking=yes -o BatchMode=yes "$host"
# publish.sh:1 ends here
