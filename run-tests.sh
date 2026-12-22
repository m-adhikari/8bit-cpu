#!/usr/bin/env bash
set -euo pipefail
cd -- "$(dirname -- "$0")"
build=$(mktemp -d)
trap 'rm -rf -- "$build"' EXIT
sources=()
for source in rtl/*.v; do
    [[ $source == *_tb.v ]] || sources+=("$source")
done
for tb in tests/*_tb.v; do
    top=${tb##*/}
    top=${top%.v}
    iverilog -g2012 -s "$top" -o "$build/sim" "${sources[@]}" "$tb"
    (cd "$build" && vvp ./sim)
done
