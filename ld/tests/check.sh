#!/bin/sh
# check.sh PROGRAM [TESTDIR]: runs PROGRAM on every case of TESTDIR/cases (default: the directory of this script; the
# format: README.md beside it) in a directory with the files of TESTDIR/base, PLZLD_ROOT the copy of TESTDIR/root, and
# compares stdout, stderr, the exit status and every file afterwards with the case: out/ the new or changed files, the
# files of base the others unchanged, nothing else. Every file of base and root gets the time 1980-01-01 00:00 first
# (the loader compares the time of an archive with that of its table of contents). Prints the cases that differ;
# status 1 when one does.
prog=$1
dir=${2:-$(dirname "$0")}
case $prog in /*) ;; *) prog=$(pwd)/$prog ;; esac
case $dir in /*) ;; *) dir=$(pwd)/$dir ;; esac
work=$(mktemp -d "${TMPDIR:-/tmp}/plzldcheck.XXXXXX") || exit 2
trap 'rm -rf "$work"' EXIT INT TERM
cp -R "$dir/root" "$work/root"
find "$work/root" -type f -exec touch -t 198001010000 {} +
n=0
bad=0
for c in "$dir"/cases/*/; do
	c=${c%/}
	[ -f "$c/args" ] || continue
	n=$((n + 1))
	name=$(basename "$c")
	rm -rf "$work/run"
	mkdir "$work/run"
	cp "$dir"/base/* "$work/run/"
	touch -t 198001010000 "$work"/run/*
	set --
	while IFS= read -r a; do set -- "$@" "$a"; done < "$c/args"
	(cd "$work/run" && PLZLD_ROOT="$work/root" "$prog" "$@" > "$work/stdout" 2> "$work/stderr"; echo $? > "$work/status")
	why=
	cmp -s "$work/stdout" "$c/stdout" || why="$why stdout"
	if [ -f "$c/stderr" ]; then cmp -s "$work/stderr" "$c/stderr" || why="$why stderr"
	elif [ -s "$work/stderr" ]; then why="$why stderr"; fi
	cmp -s "$work/status" "$c/status" || why="$why status"
	for f in "$work"/run/*; do
		[ -e "$f" ] || continue
		b=$(basename "$f")
		if [ -f "$c/out/$b" ]; then
			cmp -s "$f" "$c/out/$b" || why="$why $b"
		elif [ -f "$dir/base/$b" ]; then
			cmp -s "$f" "$dir/base/$b" || why="$why $b(changed)"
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
