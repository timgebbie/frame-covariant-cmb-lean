"""App. C of v1.1.6. Independent rational checks of the plane and circle."""
from fractions import Fraction as F
from itertools import product

RADII = (F(1, 3), F(1), F(5, 2), F(7))


def integrate(f, box, rule):
    # Both rules integrate polynomials of degree <= 5 in each variable.
    nodes, weights = rule
    a, b, c, d = box
    area = (b-a)*(d-c)
    xs = [(a+b+(b-a)*t)/2 for t in nodes]
    ys = [(c+d+(d-c)*t)/2 for t in nodes]
    return area * sum(wx*wy*f(x, y) for x, wx in zip(xs, weights)
                      for y, wy in zip(ys, weights)) / sum(weights)**2


def plane():
    # Multiply both integrals by (2 pi)^2. Test a unit lens density on
    # an asymmetric box with an affine source weight on the sampled region.
    closed = ([F(i, 2) for i in range(-2, 3)], [7, 32, 12, 32, 7])
    opened = ([F(i, 3) for i in range(-2, 3)], [11, -14, 26, -14, 11])
    count = 0
    for k, h in product(range(-2, 3), repeat=2):
        def source(x, y):
            return (x*(k-x)+y*(h-y))**2 * (20+x-2*y)

        def lens(x, y):
            return (k*x+h*y-x*x-y*y)**2 * (20+(k-x)-2*(h-y))

        # The reflection reverses each pair of endpoints.
        before = integrate(source, (k-3, k+1, h-2, h-1), closed)
        after = integrate(lens, (-1, 3, 1, 2), opened)
        assert before == after and before > 0
        count += 1
    return count


def kernel():
    count = 0
    for a, b, x, y in product(range(-2, 3), repeat=4):
        dot = a*x+b*y
        length2 = x*x+y*y
        square = ((a-x)*x+(b-y)*y)**2
        assert square == dot**2 - 2*dot*length2 + length2**2
        count += 1
    return count


def shift():
    # Square nonnegative bounds to avoid numerical square roots.
    count = 0
    for ell, j, i in product(RADII, range(9), range(-12, 13)):
        L, u = ell*F(j, 16), F(i, 12)
        exact2 = ell**2 - 2*ell*L*u + L**2
        approx = ell - L*u + (1-u*u)*L**2/(2*ell)
        bound = L**3/ell**2
        assert approx >= bound
        assert (approx-bound)**2 <= exact2 <= (approx+bound)**2
        if abs(u) == 1 or L == 0:
            assert exact2 == approx**2
        count += 1
    return count


def mean(p):
    # p is a polynomial in u=cos(theta), degree at most four. Eight
    # equally spaced directions are exact. Pair opposites before evaluating.
    return sum(sum(v*t**(i//2) for i, v in enumerate(p) if i % 2 == 0)
               for t in (F(1), F(1, 2), F(0), F(1, 2)))/4


def multiply(p, q):
    out = [F(0)]*(len(p)+len(q)-1)
    for i, x in enumerate(p):
        for j, y in enumerate(q):
            out[i+j] += x*y
    return out


def circle():
    # Local polynomial profiles C(r)=a+b*s+c*s^2, s=r^2-ell^2.
    # Integrate the exact product before comparing its powers with C4.
    profiles = [(1, 0, 0), (0, 1, 0), (0, 0, 1), (2, -3, 5)]
    count = 0
    for ell, j, (a, b, c) in product(RADII, range(1, 7), profiles):
        L = ell*F(j, 12)
        s = [L**2, -2*ell*L]
        full = [c*v for v in multiply(s, s)]
        full[0] += a+b*s[0]
        full[1] += b*s[1]
        dot = [-L**2, ell*L]
        weight = multiply(dot, dot)
        exact = mean(multiply(weight, full))
        slope = 2*ell*b
        curvature = 2*b+8*ell**2*c
        retained = ell**2*L**2*a/2 + L**4*(
            a + 17*ell*slope/16 + 3*ell**2*curvature/16)
        assert exact == retained + (b+F(13, 2)*ell**2*c)*L**6 + c*L**8
        # The sixth power in the quadratic Taylor product need not
        # be the sixth coefficient of the full angular integral.
        quadratic = [a+L**2*slope/(2*ell), -L*slope,
                     L**2*(curvature-slope/ell)/2]
        averaged = mean(multiply(weight, quadratic))
        assert averaged == retained + (slope/ell+curvature)*L**6/4
        assert (averaged == exact) == (c == 0)
        count += 1
    assert mean([0, 0, 2]) == 1
    assert mean([0, 0, F(1, 2), 0, F(-1, 2)]) == F(1, 16)
    return count


if __name__ == "__main__":
    print(f"PASS: {plane()} plane substitutions, {kernel()} vector kernels, "
          f"{shift()} radius bounds and {circle()} circle averages.")
