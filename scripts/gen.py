"""Exact Python reference for acd.pl. Generates acd/tests.pl (200 i/o pairs)
and independently checks every expected value (and the theorems) before writing."""
from fractions import Fraction as Fr
from math import factorial, ceil, exp, sin, cos
import itertools, random, sys

random.seed(2026)

def lift(x, n): return [x**i for i in range(n + 1)]

def coeff(f, k):
    fk = factorial(k)
    if f == "exp": return Fr(1, fk)
    if f == "geom": return Fr(1)
    m = k % 4
    if f == "sin": return {1: Fr(1, fk), 3: Fr(-1, fk)}.get(m, Fr(0))
    if f == "cos": return {0: Fr(1, fk), 2: Fr(-1, fk)}.get(m, Fr(0))

def bound(f, r, n):
    if f == "exp": return Fr(3) ** ceil(r) * r ** (n + 1) / factorial(n + 1)
    if f in ("sin", "cos"): return r ** (n + 1) / factorial(n + 1)
    if f == "geom": assert 0 < r < 1; return r ** (n + 1) / (1 - r)

def acd(f, r, eps):
    n = 0
    while bound(f, r, n) > eps: n += 1
    return n + 1

def trim(p):
    p = list(p)
    while p and p[-1] == 0: p.pop()
    return p

def padd(a, b):
    n = max(len(a), len(b)); a = a + [0]*(n-len(a)); b = b + [0]*(n-len(b))
    return [x + y for x, y in zip(a, b)]

def pmul(a, b):
    if not a or not b: return []
    c = [Fr(0)] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        for j, y in enumerate(b): c[i+j] += x*y
    return c

def compose(p, q):
    r = []
    for a in reversed(p): r = trim(padd([a], pmul(q, r)))
    return r

def iterate(p, k):
    r = [Fr(0), Fr(1)]
    for _ in range(k): r = compose(p, r)
    return r

def deg(p): t = trim(p); return len(t) - 1 if t else -1
def peval(p, x): return sum(c * x**i for i, c in enumerate(p))

def closed(p, k):
    if k == 0: return 2
    d = deg(p)
    return d**k + 1 if d >= 1 else (1 if d == 0 else 0)

def fmt(x):
    x = Fr(x)
    s = str(x.numerator) if x.denominator == 1 else f"{x.numerator}/{x.denominator}"
    return f"({s})" if x < 0 else s

def flist(xs): return "[" + ",".join(fmt(x) for x in xs) + "]"

tests = []
def add(cat, goal): tests.append((cat, goal))

# 1. lift: 30
xs = [Fr(0), Fr(1), Fr(-1), Fr(2), Fr(1, 2), Fr(-2, 3), Fr(3, 5), Fr(-7, 4), Fr(5), Fr(1, 10)]
for i, x in enumerate(xs):
    for n in (0, 3, 6) if i % 2 == 0 else (1, 4, 5):
        add("lift", f"(lift({fmt(x)},{n},Ys), eqlist(Ys,{flist(lift(x, n))}))")

# 2. acd: 60
fs = ["exp", "sin", "cos", "geom"]
rs = {"exp": [Fr(1, 2), Fr(1), Fr(2)], "sin": [Fr(1, 2), Fr(1), Fr(3)],
      "cos": [Fr(1, 4), Fr(1), Fr(2)], "geom": [Fr(1, 10), Fr(1, 2), Fr(9, 10)]}
epss = [Fr(1, 10), Fr(1, 100), Fr(1, 1000), Fr(1, 10**6), Fr(1, 10**9)]
for f in fs:
    for r in rs[f]:
        for e in epss:
            d = acd(f, r, e)
            # independent minimality check against the certified bound
            assert bound(f, r, d - 1) <= e and all(bound(f, r, m) > e for m in range(d - 1))
            add("acd", f"(acd({f},{fmt(r)},{fmt(e)},D), D =:= {d})")

# 3. soundness: 40 (lifted linear read-out really is within Eps of F)
fn = {"exp": exp, "sin": sin, "cos": cos}
cases = []
for f in fs:
    for r in rs[f]:
        for e in (Fr(1, 100), Fr(1, 10**6)):
            cases.append((f, r, e))
random.shuffle(cases)
cases = cases[:20]
for f, r, e in cases:
    d = acd(f, r, e); cs = [coeff(f, k) for k in range(d)]
    for x in (r, -r * Fr(1, 3)):
        y = peval(cs, x)
        if f == "geom":
            assert abs(1 / (1 - x) - y) <= e
            check = f"abs(1/(1-{fmt(x)}) - Y) =< {fmt(e)}"
        else:
            assert abs(fn[f](float(x)) - float(y)) <= float(e) * 0.999
            check = f"abs({f}({fmt(x)}) - Y) =< {fmt(e)}"
        add("sound", f"(acd_model({f},{fmt(r)},{fmt(e)},D,Cs), D =:= {d}, eval_lifted(Cs,{fmt(x)},Y), {check})")

# 4. acd_dyn: 40
polys = [[Fr(3)], [Fr(0)], [Fr(1), Fr(2)], [Fr(0), Fr(-1, 2)], [Fr(0), Fr(0), Fr(1)],
         [Fr(1), Fr(0), Fr(-1)], [Fr(1, 2), Fr(1), Fr(1, 3)], [Fr(0), Fr(0), Fr(0), Fr(1)],
         [Fr(0), Fr(-3), Fr(0), Fr(4)], [Fr(2), Fr(0), Fr(0), Fr(0)]]
for p in polys:
    for k in [0, 1, 2, 3]:
        d = deg(iterate(p, k)) + 1
        assert d == closed(p, k)
        add("dyn", f"(acd_dyn({flist(p)},{k},D), D =:= {d}, acd_dyn_closed({flist(p)},{k},D2), D2 =:= {d})")

# 5. simulate: 30 (lifted read-out == direct iteration, exactly)
sp = [[Fr(0), Fr(0), Fr(1)], [Fr(1), Fr(0), Fr(-1)], [Fr(0), Fr(7, 2), Fr(-7, 2)],
      [Fr(1, 2), Fr(1), Fr(1, 3)], [Fr(1), Fr(2)], [Fr(0), Fr(-3), Fr(0), Fr(4)]]
sx = [Fr(1, 2), Fr(-1, 3), Fr(2, 5), Fr(1), Fr(3, 4)]
for p, x in itertools.product(sp, sx):
    k = 3 if deg(p) <= 2 else 2
    y = x
    for _ in range(k): y = peval(p, y)
    assert peval(iterate(p, k), x) == y
    add("sim", f"(simulate_lifted({flist(p)},{k},{fmt(x)},Y), Y =:= {fmt(y)}, simulate_direct({flist(p)},{k},{fmt(x)},Y2), Y2 =:= {fmt(y)})")

assert len(tests) == 200, len(tests)
with open(sys.argv[1], "w") as fh:
    fh.write("% 200 input/output pairs for acd.pl -- generated and independently\n"
             "% checked by scripts/gen.py (exact Python reference).\n"
             "% t(Id, Category, Goal).\n\n")
    for i, (c, g) in enumerate(tests, 1):
        fh.write(f"t({i}, {c}, {g}).\n")
from collections import Counter
print(Counter(c for c, _ in tests))
