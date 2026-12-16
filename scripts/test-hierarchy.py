"""Independent v1.1.6 checks of the energy moment and the six angular projections.

Run with Python 3.10+. All integrals here are exact rational moments of selected
test functions. They do not establish the general Lean statements.
"""
from fractions import Fraction as Q
from math import comb, factorial, prod


def check(actual, expected, label):
    if actual != expected:
        raise ValueError(f"{label}: {actual} != {expected}")


def energy():
    # f(E) = (1-E)^2 below one, zero above. Retain the upper endpoint on a sub-band.
    for b in (Q(1, 2), Q(1)):
        moment = b**4 / 4 - 2*b**5 / 5 + b**6 / 6
        derivative = -2*b**5 / 5 + b**6 / 3
        check(derivative + 4*moment, b**4 * (1-b)**2, f"boundary at {b}")
    check((moment, derivative), (Q(1, 60), -Q(1, 15)), "energy integral")


def odd_product(n):
    return prod(range(1, n+1, 2))


def mean(i, j, k):
    """Unit-sphere average of x^i y^j z^k."""
    if i % 2 or j % 2 or k % 2:
        return Q(0)
    return Q(prod(odd_product(a-1) for a in (i, j, k)), odd_product(i+j+k+1))


def mode(n, sine=False):
    # Real or imaginary part of (x+iy)^n, a homogeneous harmonic polynomial.
    for j in range(int(sine), n+1, 2):
        yield n-j, j, (-1)**(j//2) * comb(n, j)


def norm_sq(n):
    # Squared tensor norm from counting the even-y components.
    return sum(comb(n, j) for j in range(0, n+1, 2))


def project(rank, n, field, pairing):
    """Return the redshift and angular coefficients on the left of (16).

    A is the x vector. S is diag(1,-1,0), M is diag(1,1,-2) and R sends
    (x,y,z) to (y,-x,0). The test is the cosine mode except for R, where
    its sine partner detects the orientation. No recurrence for PSTF
    multiplication or coefficients from Tab. I is used in this integral.
    """
    red, angular = Q(0), Q(0)
    for i, j, c in mode(n):
        for u, v, d in mode(rank, field == "R"):
            a, b = i+u, j+v
            # Average U P_n (e.K) and U DP_n[K] respectively.
            if field == "A":
                radial = mean(a+1, b, 0)
                direct = i*mean(a-1, b, 0) if i else 0
            elif field == "S":
                radial = mean(a+2, b, 0) - mean(a, b+2, 0)
                direct = (i-j)*mean(a, b, 0)
            elif field == "M":
                radial = mean(a+2, b, 0) + mean(a, b+2, 0) - 2*mean(a, b, 2)
                direct = (i+j)*mean(a, b, 0)
            elif field == "R":
                radial = 0
                direct = ((i*mean(a-1, b+1, 0) if i else 0)
                          - (j*mean(a+1, b-1, 0) if j else 0))
            else:
                raise ValueError(field)
            red += c*d*4*radial
            angular += c*d*(n*radial - direct)
    scale = Q(odd_product(2*rank+1), factorial(rank)*pairing)
    return red*scale, angular*scale


def rows(l):
    # With w=(1,i,0), w.A=1, w.Sw=2, Mw=w and w.R=-iw.
    # Contraction against the PSTF test discards all trace corrections.
    if l >= 1:
        yield "A+", l-1, "A", norm_sq(l-1), 4, l-1, l+3
    r = Q(l+1, 2*l+3)
    yield "A-", l+1, "A", norm_sq(l), 4*r, -(l+2)*r, -(l-2)*r
    if l >= 2:
        yield "S+", l-2, "S", 2*norm_sq(l-2), 4, l-2, l+2
    c = Q((l+1)*(l+2), (2*l+3)*(2*l+5))
    yield "S-", l+2, "S", 2*norm_sq(l), 4*c, -(l+3)*c, -(l-1)*c
    if l >= 1:
        q = Q(l, 2*l+3)
        yield "M", l, "M", norm_sq(l), 8*q, -3*q, 5*q
        yield "R", l, "R", norm_sq(l), 0, -l, -l


def main():
    energy()
    count = 0
    for l in (0, 1, 2, 3, 4, 5, 8):
        for row, n, field, pairing, red, angular, lhs in rows(l):
            a, b = project(l, n, field, pairing)
            check((a, b, a+b), (red, angular, lhs), f"rank {l}, {row}")
            if (l, row) == (2, "M"):
                check((a, b, a+b), (Q(16, 7), -Q(6, 7), Q(10, 7)), "mixed quadrupole")
            if (l, row) == (4, "S+"):
                check((a+b, -a-b), (6, -6), "raised shear")
            if (l, row) == (4, "A-"):
                check(a/4, Q(5, 11), "multiplication only")
            count += 1
    print(f"PASS: energy endpoints and {count} exact sphere tests, including mixed shear at rank 2.")


if __name__ == "__main__":
    main()
