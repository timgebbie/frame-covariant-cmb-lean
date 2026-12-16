"""Exact polynomial checks for the aligned v1.1.6 angular calculation.

Use Rodrigues' formula and direct integration on [-1,1], independently of
the PSTF recurrence. The tests concern finite ranks and a common unit axis.
"""
from fractions import Fraction as Q
from math import factorial, prod


def check(actual, expected, label):
    if actual != expected:
        raise ValueError(f"{label}: {actual} != {expected}")


def legendre(n):
    """Pairs (power, coefficient) of P_n."""
    for j in range(n//2 + 1):
        yield n-2*j, Q((-1)**j * factorial(2*n-2*j),
                       2**n * factorial(j) * factorial(n-j) * factorial(n-2*j))


def beta(n):
    return Q(factorial(n), prod(range(1, 2*n, 2)))


def projection(l, n, shear):
    # Integrate P_l(x) x^shear (1-x^2) P_n'(x). Odd terms integrate to zero.
    total = Q(0)
    for u, a in legendre(l):
        for v, b in legendre(n):
            p = u + v - 1 + int(shear)
            if v and p % 2 == 0:
                total += a*b*v*(Q(1, p+1) - Q(1, p+3))
    return (2*l+1)*total


def weights(l):
    newton = {l+1: Q((l+1)*(l+2), 2*l+3), l-1: -Q(l*(l-1), 2*l-1)}
    cdm = {l+2: Q((l+1)*(l+2)*(l+3), (2*l+3)*(2*l+5)),
           l-2: -Q(l*(l-1)*(l-2), (2*l-1)*(2*l-3)),
           l: Q(l*(l+1), (2*l-1)*(2*l+3))}
    return newton, cdm


def check_rank(l):
    newton, cdm = weights(l)
    for shear, expected in enumerate((newton, cdm)):
        for n in range(l + 4):
            check(projection(l, n, shear), expected.get(n, 0), (l, n, shear))
    # Undo the beta conversion to compare with the factorisation in (46).
    check(newton[l+1]*beta(l+1)/beta(l),
          Q((l+1)*(l+2), 2*l+3)*Q(l+1, 2*l+1), "Newtonian upper")
    check(cdm[l+2]*beta(l+2)/beta(l),
          Q((l+3)*(l+1)*(l+2), (2*l+3)*(2*l+5))*Q((l+1)*(l+2), (2*l+1)*(2*l+3)),
          "CDM upper")
    check(newton[l-1]*beta(l-1)/beta(l), -(l-1), "Newtonian lower")
    check(cdm[l-2]*beta(l-2)/beta(l), -(l-2), "CDM lower")
    rn, rc = sum(newton.values()), sum(cdm.values()) - cdm[l]
    residual = -Q(4*(2*l*l+2*l-3), (2*l-3)*(2*l-1)*(2*l+3)*(2*l+5))
    check(rn-rc-cdm[l], residual, "constant sequence")
    # For f_j=(-1)^j the two offsets see opposite parities.
    alternating = sum((-1)**n*w for n, w in newton.items()) - sum(
        (-1)**n*w for n, w in cdm.items())
    check((-1)**l*alternating, -rn-rc-cdm[l], "alternating sequence")
    if l == 4:
        check(residual, -Q(148, 5005), "rank-four residual")
        check(alternating, -Q(10288, 5005), "rank-four alternating difference")
    # Compare squared weights in (86) after division by sqrt(l).
    check(((2*l-1)*beta(l)/beta(l-1))**2 / (l*(l-1)), Q(l, l-1), "lower sample")
    check(((2*l+3)*beta(l)/beta(l+1)/4)**2 / (l*(l+1)),
          Q((2*l+3)**2*(2*l+1)**2, 16*l*(l+1)**3), "upper sample")
    return 2*(l+4)


def main():
    count = sum(check_rank(l) for l in (4, 5, 8, 12))
    # In Einstein–de Sitter the uniform growth interval starts at a_*.
    start = Q(1, 10)
    check((1-Q(1, 2))/(1-start), Q(5, 9), "finite growth interval")
    print(f"PASS: {count} Legendre projections, beta conversion, residuals and finite weights.")


if __name__ == "__main__":
    main()
