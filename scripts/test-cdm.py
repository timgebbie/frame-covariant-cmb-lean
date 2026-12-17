"""Exact controls for Fig. 3 and (71)–(72) of v1.1.6."""
from fractions import Fraction as Q
from itertools import product
from pathlib import Path
from runpy import run_path


def check(actual, expected):
    if actual != expected:
        raise AssertionError((actual, expected))


def dot(x, y):
    return sum(a*b for a, b in zip(x, y))


def screen(e, v):
    return tuple(a - b*dot(e, v) for a, b in zip(v, e))


def gradients():
    # Rows of L are gradients of the respective velocity components.
    count = 0
    for raw in ((3, 0, 0), (1, 2, 2), (-2, 1, 2), (2, 2, -1)):
        e = tuple(Q(x, 3) for x in raw)
        check(dot(e, e), 1)
        for a, b, c in product((-2, 0, 3), repeat=3):
            L = ((a, b, c), (b, 2*c, a), (c, a, -b))
            div = sum(L[i][i] for i in range(3))
            S = tuple(tuple(L[i][j] - (Q(div, 3) if i == j else 0)
                            for j in range(3)) for i in range(3))
            le = tuple(dot(row, e) for row in L)
            se = tuple(dot(row, e) for row in S)
            check(screen(e, se), screen(e, le))
            check(dot(e, se), dot(e, le)-Q(div, 3))
            count += 1
    # Pure rotation has zero shear but a nonzero projected velocity gradient.
    e = (1, 0, 0)
    L = ((0, -1, 0), (1, 0, 0), (0, 0, 0))
    check(tuple(tuple(L[i][j]+L[j][i] for j in range(3)) for i in range(3)),
          ((0, 0, 0),)*3)
    check(screen(e, tuple(dot(row, e) for row in L)), (0, 1, 0))
    return count


def channels():
    # Use the direct sphere integrator, independently of the hierarchy rows.
    sphere = run_path(str(Path(__file__).with_name("test-hierarchy.py")))
    project, norm = sphere["project"], sphere["norm_sq"]
    count = 0
    for l in range(3, 13):
        c = Q((l+1)*(l+2), (2*l+3)*(2*l+5))
        q = Q(l, 2*l+3)
        for n, field, pairing, rhs, lhs in (
            (l-2, "S", 2*norm(l-2), -(l-2), l+2),
            (l, "M", norm(l), 3*q, 5*q),
            (l+2, "S", 2*norm(l), (l+3)*c, -(l-1)*c),
        ):
            red, angular = project(l, n, field, pairing)
            check((-angular, red+angular), (rhs, lhs))
            count += 1
    return count


def figure():
    aligned = run_path(str(Path(__file__).with_name("test-aligned.py")))
    # Include the first plotted point, whose lower CDM input is a dipole.
    projection = aligned["projection"]
    for l in range(3, 2001):
        newton, cdm = aligned["weights"](l)
        gap = sum(newton.values()) - (cdm[l-2] + cdm[l+2])
        preserving = cdm[l]
        signed = gap - preserving
        denominator = (2*l-3)*(2*l-1)*(2*l+3)*(2*l+5)
        check(signed, -Q(4*(2*l*l+2*l-3), denominator))
        check(gap < Q(1, 4) < preserving, True)
        check(abs(signed), preserving - gap)
        if l <= 12:
            direct = sum(projection(l, n, False) for n in (l-1, l+1))
            direct -= sum(projection(l, n, True) for n in (l-2, l, l+2))
            check(direct, signed)
            check(preserving, Q(3*l, 2*l+3)*Q(l+1, 3*(2*l-1)))
        if l == 3:
            check(projection(3, 1, True), -Q(2, 5))
            check(signed, -Q(28, 495))
        if l == 4:
            check((gap, preserving, signed), (Q(1152, 5005), Q(20, 77), -Q(148, 5005)))
    check(abs(l*l*signed + Q(1, 2)) < Q(1, 1000), True)
    return l-2


if __name__ == "__main__":
    print(f"PASS: {gradients()} scalar gradients and a rotation control, "
          f"{channels()} shear channels and {figure()} signed residuals.")
