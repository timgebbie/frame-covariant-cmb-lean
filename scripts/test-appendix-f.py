"""App. F. Signed bending, finite endpoints and the common angular operator."""
from fractions import Fraction as Q
from itertools import product
from pathlib import Path
from runpy import run_path

aligned = run_path(str(Path(__file__).with_name("test-aligned.py")))
masses = (Q(-2), Q(0), Q(1), Q(5, 3))
impacts = (Q(1, 2), Q(1), Q(7, 3))


def whole_line():
    # Compactify the ray by z = 2bt/(1-t²), -1 < t < 1.
    count = 0
    for gm, b in product(masses, impacts):
        def primitive(t):
            return 2*gm*t/(b*(1+t*t))

        for j in range(-9, 10):
            t = Q(j, 10)
            z = 2*b*t/(1-t*t)
            radius = b*(1+t*t)/(1-t*t)
            jacobian = 2*b*(1+t*t)/(1-t*t)**2
            assert radius > 0 and radius**2 == b*b+z*z
            force = gm*b/radius**3
            derivative = 2*gm*(1-t*t)/(b*(1+t*t)**2)
            assert force*jacobian == derivative
        integral = primitive(1)-primitive(-1)
        assert integral == 2*gm/b
        for ratio in (-1, 0, 1):
            # Ratio of the section gradient to the acceleration gradient.
            acceleration, section = -integral, ratio*integral
            d = acceleration+section
            if ratio == -1:
                assert acceleration == section == d/2 and d == -4*gm/b
                assert abs(d) == 4*abs(gm)/b
                assert (d < 0) == (gm > 0)
            elif ratio == 0:
                assert d == -2*gm/b
            else:
                assert d == 0
            count += 1
    return count


def finite_ray(gm, b, left, right):
    # Left and right are distances from the lens in units of b, paired
    # with exact endpoint radii in those units. z runs from -L to R.
    L, rL = (b*x for x in left)
    R, rR = (b*x for x in right)
    s = L+R
    assert rL*rL == b*b+L*L and rR*rR == b*b+R*R
    integral = gm/b*(L/rL+R/rR)
    first_moment = gm*b*(1/rL-1/rR)
    d = -2*integral
    dx = -2*(R*integral-first_moment)
    # Integrating d(z) directly uses the primitive sqrt(b²+z²).
    integrated_d = -2*gm/b*(rR-rL+s*L/rL)
    assert dx == integrated_d
    # Contract the transported source gradient and intrinsic angular
    # derivative separately, including the sign of the emitter term.
    for X, B in ((1, 0), (0, 1), (-2, 3)):
        direct = 2*((B-R*X)*integral+X*first_moment)
        assert direct == X*integrated_d-B*d
    return d, dx/s


def endpoints():
    lengths = ((Q(3, 4), Q(5, 4)), (Q(4, 3), Q(5, 3)),
               (Q(12, 5), Q(13, 5)), (Q(24, 7), Q(25, 7)))
    count = 0
    for gm, b, left, right in product(masses, impacts, lengths, lengths):
        d, theta = finite_ray(gm, b, left, right)
        other, mirror = finite_ray(gm, b, right, left)
        assert d == other and theta+mirror == d
        if gm:
            assert 0 < abs(theta) < abs(d) < 4*abs(gm)/b
            assert (theta == mirror) == (left == right)
            assert (theta/d > Q(1, 2)) == (left < right)
        count += 1
    a, b = lengths[:2]
    assert finite_ray(Q(1), Q(1), a, b) == (Q(-14, 5), Q(-8, 5))
    assert finite_ray(Q(1), Q(1), b, a) == (Q(-14, 5), Q(-6, 5))
    return count


def angular():
    # Direct integration of Legendre polynomials on the signed screen.
    # The section term moves across the hierarchy with a minus sign.
    count = 0
    for l in range(4, 17):
        upper = Q((l+1)*(l+2), 2*l+3)
        lower = Q(l*(l-1), 2*l-1)
        residual = Q(2*(2*l*l+2*l-1), (2*l-1)*(2*l+3))
        assert upper-lower == residual
        for a, c in ((1, -1), (1, 1), (-2, 3)):
            central = 0
            for n in range(l-3, l+4):
                proj = aligned["projection"](l, n, False)
                total = a*proj-c*proj
                expected = {l+1: upper, l-1: -lower}.get(n, 0)
                assert total == (a-c)*expected
                central += total
                count += 1
            assert central == (a-c)*residual
    return count


if __name__ == "__main__":
    print(f"PASS: {whole_line()} signed bending cases, {endpoints()} finite rays "
          f"and {angular()} aligned projections.")
