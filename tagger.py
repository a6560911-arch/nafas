import re
CARD_CLS = ('cd', 'card', 'tile', 'row')

def _match_end(h, start):
    """given index of '<div', return index just after its matching '</div>'"""
    depth = 0; i = start
    while i < len(h):
        if h.startswith('<div', i):
            depth += 1; i += 4
        elif h.startswith('</div>', i):
            depth -= 1; i += 6
            if depth == 0: return i
        else:
            i += 1
    return len(h)

def _has_attr(h, start, attr, span=200):
    return attr in h[start:start + span].split('>')[0]

def _insert_attr(h, start, attr):
    gt = h.index('>', start)
    return h[:gt] + ' ' + attr + h[gt:]

def tag(h, expect=None):
    # 1. collect card candidates with spans
    cands = []
    for m in re.finditer(r'<div class="([^"]*)"', h):
        cls = m.group(1).split()
        if any(c in CARD_CLS for c in cls):
            end = _match_end(h, m.start())
            cands.append((m.start(), end))
    # leaf cards only, then keep the most numerous class group
    leaves = []
    for s, e in cands:
        inner = [1 for s2, e2 in cands if s2 > s and e2 <= e]
        if not inner:
            cls = h[s:h.index('>', s)].split('class="')[1].split('"')[0].split()
            g = next((c for c in cls if c in CARD_CLS), 'cd')
            leaves.append((s, e, g))
    from collections import Counter
    if leaves:
        cnt = Counter(g for _, _, g in leaves)
        pick = None
        if expect:
            for g, n in cnt.items():
                if n == expect: pick = g; break
        if pick is None:
            best = cnt.most_common(1)[0]
            if best[1] >= 2: pick = best[0]
        if pick: leaves = [(s, e, g) for s, e, g in leaves if g == pick]
    leaves = [(s, e) for s, e, g in leaves]
    # 2. build insertion list
    inserts = []   # (position, attr)
    for i, (s, e) in enumerate(leaves):
        if not _has_attr(h, s, 'data-card'):
            inserts.append((s, 'data-card="%d"' % i))
    # nav items
    nav_i = 0
    for m in re.finditer(r'<div class="it[^"]*"', h):
        if not _has_attr(h, m.start(), 'data-nav'):
            inserts.append((m.start(), 'data-nav="%d"' % nav_i))
        nav_i += 1
    for m in re.finditer(r'<div class="btn[^"]*"', h):
        if not _has_attr(h, m.start(), 'data-btn'):
            inserts.append((m.start(), 'data-btn="1"'))
    for m in re.finditer(r'<div class="seal[^"]*"', h):
        if not _has_attr(h, m.start(), 'data-seal'):
            inserts.append((m.start(), 'data-seal="1"'))
    for m in re.finditer(r'<div class="back[^"]*"', h):
        if not _has_attr(h, m.start(), 'data-back'):
            inserts.append((m.start(), 'data-back="1"'))
    # apply right-to-left
    for pos, attr in sorted(inserts, key=lambda x: -x[0]):
        h = _insert_attr(h, pos, attr)
    # 3. screens with no control at all: make the body a forward tap target
    if 'data-card' not in h and 'data-btn' not in h and 'data-nav' not in h:
        m = re.search(r'<div class="body"', h) or re.search(r'<div class="screen', h)
        if m and not _has_attr(h, m.start(), 'data-card'):
            h = _insert_attr(h, m.start(), 'data-card="0"')
    return h
