"""Check every href/src in the HTML output: target file exists and anchor exists."""
import os, re, sys
from urllib.parse import unquote

root = sys.argv[1]
ids = {}
files = []
for d, _, fs in os.walk(root):
    for f in fs:
        p = os.path.join(d, f)
        if f.endswith('.html'):
            files.append(p)
            t = open(p, encoding='utf-8').read()
            ids[os.path.normpath(p)] = set(re.findall(r'\b(?:id|name)="([^"]+)"', t))
broken = []
for p in files:
    t = open(p, encoding='utf-8').read()
    for m in re.finditer(r'\b(?:href|src)="([^"]+)"', t):
        u = m.group(1)
        if u.startswith(('http:', 'https:', 'mailto:', 'javascript:')):
            continue
        path, _, anchor = u.partition('#')
        tgt = os.path.normpath(os.path.join(os.path.dirname(p), unquote(path))) if path else os.path.normpath(p)
        if not os.path.exists(tgt):
            broken.append((p, u)); continue
        if anchor and tgt.endswith('.html') and anchor not in ids.get(tgt, set()):
            broken.append((p, u))
imgs_no_alt = sum(len(re.findall(r'<img(?![^>]*\balt=)[^>]*>', open(p, encoding='utf-8').read())) for p in files)
print('broken links:', len(broken))
for b in broken[:10]:
    print('  ', b)
print('images without alt text:', imgs_no_alt)
