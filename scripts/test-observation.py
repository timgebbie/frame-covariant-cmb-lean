"""Independent finite checks for v1.1.6, Sec. V, Tab. II and Fig. 1.

Run with Python 3.10+. These checks test particular implications and their
boundaries. They make no assumptions about the v1.2.5 claim inventory.
"""
from fractions import Fraction as Q
from itertools import product
from math import atan, sin, sqrt
from pathlib import Path
from runpy import run_path


def check(actual, expected, label):
    if actual != expected:
        raise ValueError(f"{label}: {actual} != {expected}")


def observation():
    # At x=0 take sin(n*x0) - sin(n*x1) + 2*x2 + sin(x3) + sin(2*x3)
    # - sin(x4) - sin(2*x4) + 3*x5 + sin(n*x6) + sin(n*x7) - 4*x8.
    count = 0
    for n in (2, 7, 32, 127):
        gradient = (n, -n, 2, 3, -3, 3, n, n, -4)
        largest = 0
        for v in product((-1, 1), repeat=9):
            full = sum(a*b for a, b in zip(gradient, v))
            screen = n*(v[0]-v[1]+v[6]+v[7])
            rest = 2*v[2] + 3*(v[3]-v[4]) + 3*v[5] - 4*v[8]
            check(full-screen, rest, (n, v))
            largest = max(largest, abs(full-screen))
            count += 1
        check(largest, 15, "sharp residual bound")
        # A purely radial sin(n*x2) or intrinsic sin(n*x3) has slope n.
        # Use the odd centred quotient at the origin for each excluded case.
        for i in (2, 3):
            h = 1e-5/n
            def field(t):
                return sin(n*t[i])
            x = [h if j == i else 0 for j in range(9)]
            slope = (field(x) - field([-z for z in x]))/(2*h)
            check(abs(slope/n - 1) < 2e-11, True, ("lost bound", i, n))
    return count


def observer_power():
    # Ordinary Legendre amplitudes. Only the angular part of the boost.
    project = run_path(str(Path(__file__).with_name("test-aligned.py")))["projection"]
    check(project(2, 2, False), 0, "diagonal")
    check(project(2, 3, False), Q(12, 7), "octupole to quadrupole")
    check(project(4, 3, False), -Q(12, 7), "octupole to rank four")
    # For F=P2+s P3 the logarithmic slope of the sample quadrupole
    # power is twice the induced P2 coefficient. Average the two signs with equal weight.
    slopes = [2*(project(2, 2, False)+s*project(2, 3, False)) for s in (1, -1)]
    check(slopes, [Q(24, 7), -Q(24, 7)], "single skies")
    check(sum(slopes)/2, 0, "zero neighbour cross moment")


def bending():
    # z=b*tan(t) changes the positive force to (GM/b)*cos(t) dt.
    for b in (Q(1, 4), Q(1), Q(5)):
        gm = Q(3, 2)
        def accumulated(z):
            return float(gm/b)*(sin(atan(z/b))+1)
        total = 2*gm/b
        check(accumulated(0), float(total/2), "closest approach")
        fraction = (accumulated(b)-accumulated(-b))/total
        check(abs(fraction-1/sqrt(2)) < 1e-14, True, "central interval")
        check(-2*total, -4*gm/b, "signed sum")
    # For constant a and K, integrate -K dt from emission to reception.
    a, k, s = Q(2, 3), Q(3), Q(5)
    rotation = -k*(0-(-a*s))
    check(rotation, -10, "rotation")
    check(rotation*s/2, -25, "displacement")


def frames():
    # Components (t,x,y,z). Resolve the same null p in three unit frames.
    def dot(a, b):
        return sum(x*y for x, y in zip(a[1:], b[1:]))-a[0]*b[0]

    p = (Q(5), Q(3), Q(4), Q(0))
    check(dot(p, p), 0, "null")
    for u, energy in [((Q(1), 0, 0, 0), 5), ((Q(5, 4), Q(3, 4), 0, 0), 4),
                      ((Q(5, 3), 0, Q(-4, 3), 0), Q(41, 3))]:
        check(dot(u, u), -1, "observer")
        e = -dot(p, u)
        check(e, energy, "Doppler energy")
        d = tuple(x/e-y for x, y in zip(p, u))
        check((dot(d, u), dot(d, d)), (0, 1), "rest direction")
        q = tuple(e*(x+y) for x, y in zip(u, d))
        check(q, p, "reconstruction")
        p = q
    # Differentiate the transverse part of R+g(U,R)U at FLRW for
    # R=EH u, U(t)=(cosh(t),sinh(t),0,0), with e along y.
    energy, hubble = Q(5), Q(2, 3)
    R = (energy*hubble, 0, 0, 0)
    u, du = (1, 0, 0, 0), (0, 1, 0, 0)
    shift = dot(du, R)*u[1]+dot(u, R)*du[1]
    check(shift, -energy*hubble, "projector sign")
    check(shift/(-energy), hubble, "screen rate")
    # Equal terminal traces alone do not determine the transport law.
    def trace(t, c):
        return 2+3*t+c*t*(t-4)
    check([trace(t, 0) for t in (0, 4)], [2, 14], "emission plus integrated source")
    check([trace(t, 1) for t in (0, 4)], [2, 14], "same endpoints")
    check([trace(2, c) for c in (0, 1)], [8, 4], "distinct interior traces")


if __name__ == "__main__":
    count = observation()
    observer_power()
    bending()
    frames()
    print(f"PASS: {count} signed map variations, boost power, bending and frame checks.")
