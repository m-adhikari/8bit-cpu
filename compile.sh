#!/usr/bin/env bash
set -euo pipefail
cd -- "$(dirname -- "$0")"
build=$(mktemp -d)
trap 'rm -rf -- "$build"' EXIT
iverilog -g2012 -s cpu_top_tb -o "$build/sim" rtl/*.v tests/cpu_top_tb.v
vvp "$build/sim"
