#!/bin/sh
# Rebuild the statistics of note 13 from the two archived manuscripts.
# Run from the directory that holds the clones yang-mills-group/OpenAI-informal-20261027 and -20261115.
# Needs Poppler (pdftotext), Python 3.11 with pypdf and tiktoken (o200k_base).
set -eu
HERE=$(cd "$(dirname "$0")" && pwd)
export YM_RELEASE=${YM_RELEASE:-$(pwd)}
export YM_ANALYSIS=${YM_ANALYSIS:-$YM_RELEASE/analysis}
mkdir -p "$YM_ANALYSIS/text"
pdftotext -layout OpenAI-informal-20261027/yang-mills-with-qcd-and-su5.pdf "$YM_ANALYSIS/text/yang-mills-with-qcd-and-su5.txt"
pdftotext -layout OpenAI-informal-20261115/continuum-yang-mills-theory.pdf "$YM_ANALYSIS/text/continuum-yang-mills-theory.txt"
python3 "$HERE/ymstruct.py"   # sections, subsections, tokens, outline -> *.structure.json/csv, *.units.json
python3 "$HERE/ymdup.py"      # version pairing and verbatim overlap -> duplication.json
python3 "$HERE/ymsame.py"     # same-task similarity and cross-references -> same_task.json
python3 "$HERE/ymdiff.py"     # sentence-level October/November comparison -> version_diff.json
python3 "$HERE/ymtables.py"   # tables and checks quoted in the note -> parts_table.md, version_pairs.csv, summary.json
