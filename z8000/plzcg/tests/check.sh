#!/bin/sh
# check.sh PROGRAM [CASEDIR]: runs PROGRAM on every case of CASEDIR (default: cases beside this script; the format:
# README.md beside it) in an empty directory with the files of in/ and the arguments of args, and compares stdout,
# the exit status and every file afterwards with the case: out/ the new or changed files, in/ the others unchanged,
# nothing else. Prints the cases that differ; status 1 when one does.
prog=$1
dir=${2:-$(dirname "$0")/cases}
case $prog in /*) ;; *) prog=$(pwd)/$prog ;; esac
work=$(mktemp -d "${TMPDIR:-/tmp}/plzcheck.XXXXXX") || exit 2
trap 'rm -rf "$work"' EXIT INT TERM
export SOURCE_DATE_EPOCH=0 # the date of the listing
n=0
bad=0
for c in "$dir"/*/; do
	c=${c%/}
	[ -f "$c/args" ] || continue
	n=$((n + 1))
	name=$(basename "$c")
	rm -rf "$work/run"
	mkdir "$work/run"
	cp "$c"/in/* "$work/run/" 2>/dev/null
	set --
	while IFS= read -r a; do set -- "$@" "$a"; done < "$c/args"
	(cd "$work/run" && "$prog" "$@" > "$work/stdout" 2> "$work/stderr"; echo $? > "$work/status")
	why=
	cmp -s "$work/stdout" "$c/stdout" || why="$why stdout"
	[ -s "$work/stderr" ] && why="$why stderr"
	cmp -s "$work/status" "$c/status" || why="$why status"
	for f in "$work"/run/*; do
		[ -e "$f" ] || continue
		b=$(basename "$f")
		if [ -f "$c/out/$b" ]; then
			cmp -s "$f" "$c/out/$b" || why="$why $b"
		elif [ -f "$c/in/$b" ]; then
			cmp -s "$f" "$c/in/$b" || why="$why $b(changed)"
		else
			why="$why $b(new)"
		fi
	done
	for f in "$c"/out/*; do
		[ -e "$f" ] || continue
		[ -f "$work/run/$(basename "$f")" ] || why="$why $(basename "$f")(missing)"
	done
	if [ -n "$why" ]; then
		echo "DIFF $name:$why"
		bad=$((bad + 1))
	fi
done
echo "$((n - bad)) of $n cases as expected"
[ "$bad" -eq 0 ]
