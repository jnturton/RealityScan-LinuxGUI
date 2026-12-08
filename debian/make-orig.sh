#!/bin/sh
# Usage: make-orig.sh <git-checkout> <version> <outdir>
# Builds realityscan-gtk_<version>.orig.tar.xz: upstream source + vendored crates.io deps.
set -eu
src=$1; ver=$2; out=$3
name=realityscan-gtk-$ver
tmp=$(mktemp -d)
git -C "$src" archive --prefix="$name/" HEAD -- . ":(exclude)debian" | tar -x -C "$tmp"
(cd "$tmp/$name" && cargo vendor --locked vendor >/dev/null)
mkdir -p "$out"
tar -C "$tmp" --sort=name --owner=0 --group=0 --numeric-owner --mtime=@"$(git -C "$src" log -1 --format=%ct)" -cJf "$out/realityscan-gtk_$ver.orig.tar.xz" "$name"
rm -rf "$tmp"
ls -la "$out"
