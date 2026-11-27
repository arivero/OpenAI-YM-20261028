"""Print the transcription of one PDF page from a v1/v2 Markdown file.

usage: python3 showpage.py FILE.md PAGE
"""
import re
import sys

path, page = sys.argv[1], int(sys.argv[2])
text = open(path, encoding="utf-8").read()
m = re.search(r'<a id="pdf-page-%d"></a>\n' % page, text)
if not m:
    sys.exit("page not found")
n = re.search(r'<a id="pdf-page-%d"></a>\n' % (page + 1), text)
print(text[m.start(): n.start() if n else len(text)])
