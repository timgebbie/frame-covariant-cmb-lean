"""Finite, exact checks of v1.1.6 Eqs. (53)–(56) and the Fig. 2 inset."""
from fractions import Fraction as Q
from pathlib import Path
from runpy import run_path


def check(x, y, where):
    if x != y:
        raise ValueError(f"{where}: {x} != {y}")


def angular():
    # Integrate ordinary Legendre polynomials first. Convert the result to
    # the unit-axis PSTF normalisation and remove the upper contraction.
    tools = run_path(str(Path(__file__).with_name("test-aligned.py")))
    beta, project = tools["beta"], tools["projection"]
    count = 0
    for ell in range(2, 13):
        for n in range(ell+4):
            weight = project(ell, n, False)*beta(n)/beta(ell)
            expected = 0
            if n == ell-1:
                expected = -(ell-1)
            if n == ell+1:
                weight /= Q(ell+1, 2*ell+1)
                expected = Q((ell+1)*(ell+2), 2*ell+3)
            check(weight, expected, (ell, n))
            count += 1
    return count


def integrate(f, s):
    # Simpson's rule is exact on the polynomials of degree <= 3 used here.
    return s*(f(Q(0))+4*f(s/2)+f(s))/6


def primary():
    count = 0
    for s in (Q(1, 3), Q(1), Q(5)):
        for a, h in ((1, 0), (1, 1), (1, -1), (-2, 1)):
            # Unit radial profiles 1+r for both potential gradients.
            def force(r):
                return (a-h)*(1+r)

            def rotation(x):
                return -integrate(force, x)

            dx = integrate(rotation, s)
            check(dx, -(a-h)*(s*s/2+s**3/6), "Born displacement")
            check(dx/s, -integrate(lambda r: (1-r/s)*force(r), s), "efficiency")
            for X, B in ((1, 0), (0, 1), (2, -3)):
                # The acceleration-only case checks Eq. (55). The other
                # forces exercise the same calculus with signed test data.
                def tau(x, e):
                    return X*x+B*e+x*e

                def deriv(r):
                    # At x=e=0, use an exact centred difference in a
                    # tangent chart. The quadratic cross term cancels.
                    t = Q(1, 7)
                    y = -(s-r)*t
                    return (tau(y, t)-tau(-y, -t))/(2*t)

                check(deriv(s), B, "intrinsic term at the emitter")
                lhs = integrate(lambda r: deriv(r)*force(r), s)
                check(lhs, X*dx-B*rotation(s), "emitter sign")
                count += 1
    return count


def efficiency(r, s):
    if s <= 0 or r < 0:
        raise ValueError("positive source distance and nonnegative lens distance required")
    return 1-r/s if r < s else Q(0)


def foreground():
    count = 0
    for b in (Q(1), Q(7, 3), Q(10)):
        for fraction in (Q(1, 5), Q(1, 2), Q(4, 5), Q(1)):
            s = fraction*b
            own = integrate(lambda r: efficiency(r, s), s)
            inserted = integrate(lambda r: efficiency(r, b), s)
            check(own, s/2, "own area")
            check(inserted, s*(1-s/(2*b)), "inserted area")
            check(inserted/own, 2-s/b, "area ratio")
            for r in (Q(0), s/4, s/2, 3*s/4, 99*s/100):
                ratio = efficiency(r, b)/efficiency(r, s)
                check(ratio, s*(b-r)/(b*(s-r)), "single lens")
                if s < b:
                    check(ratio == inserted/own, r == s/2, "unique midpoint")
                count += 1
            check(efficiency(s, s), 0, "no ratio at the source")
            check(efficiency((s+b)/2, s), 0, "no response behind source")
            if s < b:
                check(efficiency((s+b)/2, b) > 0, True, "spurious background lens")
            # A different radial weight changes the ratio.
            weighted = integrate(lambda r: r*efficiency(r, b), s)
            check(weighted/integrate(lambda r: r*efficiency(r, s), s),
                  3-2*s/b, "linearly weighted foreground")
    return count


if __name__ == "__main__":
    print(f"PASS: {angular()} angular projections, {primary()} emission integrals, "
          f"{foreground()} foreground ratios and endpoint checks.")
