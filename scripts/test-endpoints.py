"""Rational controls for (68)–(70) and fixed receiver labels on a selected ray."""
from fractions import Fraction as Q
from itertools import product


def check(actual, expected):
    if actual != expected:
        raise AssertionError((actual, expected))


# Polynomial coefficients in ascending powers of distance.
def value(p, s):
    return sum(a*s**i for i, a in enumerate(p))


def primitive(p):
    return (0,) + tuple(Q(a, i+1) for i, a in enumerate(p))


def derivative(p):
    return tuple(i*a for i, a in enumerate(p) if i)


def integral(p, q, s):
    return sum(Q(a*b, i+j+1)*s**(i+j+1)
               for i, a in enumerate(p) for j, b in enumerate(q))


def rays():
    count = 0
    for s in (Q(1, 2), Q(3), Q(7, 3)):
        for force in ((2,), (-s, 2), (1, -2, 3), (0, 2, 0, -1)):
            rotation = tuple(-a for a in primitive(force))
            check(value(rotation, 0), 0)
            angle = value(rotation, s)
            displacement = value(primitive(rotation), s)
            check(displacement, -integral(force, (s, -1), s))
            check(displacement/s, -integral(force, (1, -1/s), s))
            if force == (-s, 2):
                check(angle, 0)
                check(displacement, s**3/6)
            # Components of G are tested separately by linearity.
            for g in ((1,), (1, -3, 2), (0, 2, 1, -1)):
                endpoint = -value(g, s)*angle
                bulk = integral(derivative(g), rotation, s)
                check(integral(force, g, s), endpoint + bulk)
                count += 1
            # Primary emission G(r) = B - (s-r)X.
            for b, x in ((0, 1), (1, 0), (1, 1), (-2, 3)):
                check(integral(force, (b-s*x, x), s), -b*angle + x*displacement)
                count += 1
    return count


def normalisation():
    count = 0
    # Positive scale c=exp(phi). Use different values at the two ends.
    for n, ce, cr in product(range(9), (Q(1, 2), Q(1), Q(3)), (Q(1), Q(5, 3))):
        for c in (ce, cr):
            lower, basis = c**n, (1/c)**n
            check(lower*basis, 1)
            check(lower*(1/c**2)**n, basis)
            # An angular derivative has n-1 direction factors and one
            # metric-raised screen gradient. Its net weight is 1/c.
            if n:
                check(lower*(1/c)**(n-1)/c**2, 1/c)
        check(ce**n/cr**n * (1/ce)**n/(1/cr)**n, 1)
        count += 1
    return count


def metric(x, y):
    return -x[0]*y[0] + sum(a*b for a, b in zip(x[1:], y[1:]))


def read(p, u):
    energy = -metric(p, u)
    direction = tuple(Q(a, energy)-b for a, b in zip(p, u))
    check(metric(u, u), -1)
    check(energy > 0, True)
    check(metric(direction, u), 0)
    check(metric(direction, direction), 1)
    return energy, direction


def frames():
    rest = (1, 0, 0, 0)
    x = (Q(5, 4), Q(3, 4), 0, 0)
    y = (Q(5, 3), 0, Q(-4, 3), 0)
    photons = ((5, 3, 4, 0), (5, 3, -4, 0), (13, 0, 5, 12))
    count = 0
    for p, receiver in product(photons, (rest, x, y)):
        check(metric(p, p), 0)
        for observers in ((), (x,), (x, y), (y, x, rest, y)):
            momentum = p
            for u in observers:
                energy, direction = read(momentum, u)
                momentum = tuple(energy*(a+b) for a, b in zip(u, direction))
                check(momentum, p)
            check(read(momentum, receiver), read(p, receiver))
            count += 1
    # Identical energies in two frames need not identify the ray.
    for u in (rest, x):
        a, b = (read(p, u) for p in photons[:2])
        check(a[0], b[0])
        check(a[1] != b[1], True)
    check(read(photons[0], rest)[1] != read(photons[0], x)[1], True)
    return count


if __name__ == "__main__":
    print(f"PASS: {rays()} endpoint and bulk pairings, {normalisation()} scale pairs, "
          f"{frames()} fixed receiver comparisons and equal-energy controls.")
