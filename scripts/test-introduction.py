"""Exact examples for the introduction and spatial signature, V4-007–012."""
from fractions import Fraction as F
from itertools import product


def pullbacks():
    # Pull back t*x² + t²*x by x -> x + t*a. Interpolate at four
    # parameter values to isolate the linear and quadratic coefficients.
    count = 0
    for x, a in product((-3, -1, 1, 3), (-2, -1, 0, 1, 2)):
        def field(t):
            y = x + t*a
            return t*y*y + t*t*y
        odd = field(1)-field(-1)
        assert F(8*odd-field(2)+field(-2), 12) == x*x
        assert F(field(1)+field(-1), 2) == x + 2*x*a
        assert (field(1)+field(-1) == 2*x) == (a == 0)
        count += 1
    return count


def growth():
    # Same local coefficient n. Separate the path average from the
    # possible n dependence of a derivative in a non-screen slot.
    for n in range(1, 33):
        cells = [(-1)**j for j in range(n)]
        assert n*F(sum(cells), n) == n % 2
        assert n*F(sum(abs(x) for x in cells), n) == n
        # Opposite angular slopes can cancel. Evaluate the derivative
        # along (1,1,1) by a centred difference of a quadratic map.
        def variation(radial):
            def sky(x, y, z):
                return n*(x-y) + radial*z + n*z*z
            return F(sky(1, 1, 1)-sky(-1, -1, -1), 2)
        assert variation(3) == 3
        assert variation(n) == n
    return 32


def remapping():
    # Source t*(x+t*d)^2. Average over the two deflection signs.
    # Extract the fourth-order power, removing its quadratic and sextic parts.
    def fourth(x, d):
        def even(t):
            return sum((t*(x+t*s*d)**2)**2 for s in (-1, 1)) // 2
        return F(12*even(2) - 39*even(1) - even(3), 72)
    count = 0
    for x, d in product((-2, -1, 1, 2), (-3, -2, -1, 1, 2, 3)):
        once = fourth(x, d)
        assert once == 6*x*x*d*d > 0
        assert fourth(x, d+d) == 4*once != once+once
        count += 1
    return count


def shear():
    # For axial STF diag(-s,-s,2s), e.S.e = 3s*z²-s. Project this
    # times P_n(z) on the two outer modes by exact polynomial integration.
    polynomials = [[F(1)], [F(0), F(1)]]
    for k in range(1, 11):
        p, q = polynomials[-1], polynomials[-2]
        polynomials.append([((2*k+1)*(p[i-1] if i else 0)
                             - k*(q[i] if i < k else 0))/(k+1)
                            for i in range(k+2)])
    count = 0
    for n, s, sign in product(range(2, 10), (-1, 0, 1), (-1, 1)):
        m = n + 2*sign
        value = sum(a*b*s*(F(3, i+j+3)-F(1, i+j+1))
                    for i, a in enumerate(polynomials[n])
                    for j, b in enumerate(polynomials[m]) if (i+j) % 2 == 0)
        expected = (F((n+1)*(n+2), (2*n+1)*(2*n+3)) if sign == 1
                    else F(n*(n-1), (2*n+1)*(2*n-1)))
        assert (2*m+1)*value == 3*s*expected
        assert (value == 0) == (s == 0)
        count += 1
    return count


def screens():
    def dot(x, y):
        return -x[0]*y[0] + sum(x[i]*y[i] for i in (1, 2, 3))
    basis = [tuple(int(i == j) for i in range(4)) for j in range(4)]
    count = 0
    for w, z in product(range(-2, 3), range(-3, 4)):
        # Boost in x and choose a direction in the boosted x,y plane.
        v = F(w, 4)
        c, s = (1+v*v)/(1-v*v), 2*v/(1-v*v)
        a, b = F(1-z*z, 1+z*z), F(2*z, 1+z*z)
        u, e = (c, s, 0, 0), (a*s, a*c, b, 0)
        assert (dot(u, u), dot(e, e), dot(u, e)) == (-1, 1, 0)

        def project(x, sign):
            return tuple(t + dot(u, x)*r - sign*dot(e, x)*q
                         for t, r, q in zip(x, u, e))

        for sign, trace in ((0, 3), (1, 2), (-1, 4)):
            assert sum(project(x, sign)[i] for i, x in enumerate(basis)) == trace
            assert project(u, sign) == (0, 0, 0, 0)
            assert project(e, sign) == tuple((1-sign)*r for r in e)
            if sign == -1:
                assert project(project(e, sign), sign) != project(e, sign)
                continue
            for x in basis + [(3, -2, 5, 1)]:
                y = project(x, sign)
                assert project(y, sign) == y
                assert dot(x, y) == dot(y, y) >= 0
                assert dot(y, y) == (-s*x[0]+c*x[1])**2 + x[2]**2 + x[3]**2 - sign*dot(e, x)**2
        count += 1
    return count


if __name__ == "__main__":
    print(f"PASS: {pullbacks()} pullbacks, {growth()} rank tests, {remapping()} remappings, "
          f"{shear()} shear projections and {screens()} boosted screens.")
