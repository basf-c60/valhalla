"""Compare the passes recorded by strategies/s_pass.py with the result worked out from the seed.

For each pass the seed that RANDOMIZE set is the SEED value seen while the program is on line 8100 (the frame counter at that
moment). From it the ROM generator gives the two random numbers of each try (characters.py: _rnd_arrays), and so the try,
if any, at which the character is chosen and passes its test. The script checks every SEED value seen during the pass against
that sequence, compares the predicted and the recorded outcome, and counts the true number of tries (ten for a pass with no
arrival, the number of the try for a pass that ends with one).

    python3 tools/passcheck.py work/charobs/pass_4.txt
"""
import re, sys, ast, os
sys.path.insert(0, os.path.dirname(__file__))
import characters as C


def step(s):
    return ((s + 1) * 75) % 65537 - 1


def predict(c, seed0, tries=10, home=False):
    s = seed0; seq = []
    for k in range(1, tries + 1):
        s = step(s); n = int(s / 65536 * 38) + 2; seq.append(s)
        s = step(s); r = s / 65536; seq.append(s)
        f = abs(c['align'] - 15)            # the player's alignment is 15 (line 4010: f below 5 or above 11)
        if n == c['n'] and (home or (c['follow'] > r * 8 and (f < 5 or f > 11))):
            return k, seq
    return None, seq


def check(path):
    by = {c['n']: c for c in C.characters()}
    home = 'home' in os.path.basename(path)
    X = int(re.search(r'pass_(?:home_)?(\d+)', path).group(1)); c = by[X]
    agree = disagree = badseq = 0; true_tries = 0; arrivals = 0; counted = 0; offsets = set()
    for line in open(path):
        m = re.match(r'PASS (\d+) F (\d+) arrived (\w+) frames (\d+) trace (.*)', line)
        if not m: continue
        F, arrived, trace = int(m.group(2)), m.group(3) == 'True', ast.literal_eval(m.group(5))
        seed0 = next((s for k, p, s in trace if p == 8100), None)
        if seed0 is None: badseq += 1; continue
        offsets.add((seed0 - F) % 65536)
        k, seq = predict(c, seed0, home=home)
        seen = [s for k_, p, s in trace if p in (4010, 4020) and s != seed0]
        if any(s not in seq for s in seen): badseq += 1
        if (k is not None) == arrived: agree += 1
        else: disagree += 1; print('DISAGREE', line[:120])
        arrivals += arrived; true_tries += k if k else 10
        counted += sum(1 for k_, p, s in trace if p == 4020) + (1 if arrived else 0)
    fc = abs(c['align'] - 15); pp = C.per_pass(c, True) if home else (C.per_pass(c) if (fc < 5 or fc > 11) else 0.0)
    e = 1 - (1 - pp) ** 0.1
    print(f'PASSCHECK {c["name"]}{" home" if home else ""} passes {agree + disagree} agree {agree} disagree {disagree} '
          f'seed sequences not matching {badseq} offset F->seed {sorted(offsets)} arrivals {arrivals} true tries {true_tries} '
          f'per try {arrivals / max(1, true_tries):.4f} tries counted at line 4020 {counted} per-pass chance worked out {pp:.4f} '
          f'per pass seen {arrivals / max(1, agree + disagree):.4f} per try worked out {e:.4f}')


if __name__ == '__main__':
    for p in sys.argv[1:]:
        check(p)
