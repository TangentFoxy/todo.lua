#!/bin/sh
set -eu

script="$(pwd)/todo.lua"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
cd "$tmp"
touch todo.txt
today=$(date +%Y-%m-%d)

luajit "$script" add '(A)' buy milk
luajit "$script" add '(Z)' 2023-01-02 buy eggs
luajit "$script" add call home
luajit "$script" add 2023-03-04 read
luajit "$script" add '(a)' lowercase

diff -u - todo.txt <<EOF
(A) $today buy milk
(Z) 2023-01-02 buy eggs
$today call home
2023-03-04 read
$today (a) lowercase
EOF
