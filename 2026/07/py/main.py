import sys, re

from sympy import Symbol, Matrix, Eq, solve, linsolve

def symconst(x, y):
    return Matrix([x, y])

def sympoint(s):
    return Matrix([Symbol(f'{s}_x'), Symbol(f'{s}_y')])

def parse(line, collection):
    if m := re.match(r'^(.+?) is at (\d+),(\d+)$', line):
        v, x, y = m.groups()
        collection.extend(list(sympoint(v) - symconst(x, y)))

    elif m := re.match(r'^(.+?) is between (.+?) and (.*)', line):
        v, p1, p2 = m.groups()
        collection.extend(list(sympoint(v) - (sympoint(p1) + sympoint(p2))/2))

    elif m := re.match(r'^(.+?) is ([+-]\d+),([+-]\d+) from (.+)', line):
        v, dx, dy, f = m.groups()
        collection.extend(list(sympoint(v) - (sympoint(f) + symconst(dx, dy))))

    else:
        raise ValueError(f"unknown: {line}")



with open(sys.argv[1], 'r') as f:
    eqs = []
    for line in f:
        parse(line, eqs)

    # for e in eqs:
    #     print(e)

    all_vars = sorted(set().union(*(eq.free_symbols for eq in eqs)), key=str)
    sol = solve(eqs, all_vars)

    res = []
    for v in sympoint('X'):
        res.append(sol[v])

    print(res)
