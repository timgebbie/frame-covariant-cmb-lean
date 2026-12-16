"""Exact finite checks for (63)–(67) and the two signed bending terms."""
from fractions import Fraction as Q
from itertools import product

I = range(3)
basis = tuple(tuple(int(i == j) for i in I) for j in I)


def matrix(entry):
    return tuple(tuple(entry(i, j) for j in I) for i in I)


zero = matrix(lambda i, j: 0)


def trace(a):
    return sum(a[i][i] for i in I)


def combine(*terms):
    return matrix(lambda i, j: sum(c*a[i][j] for c, a in terms))


def tf(a):
    # All tensors projected here are symmetric.
    return combine((1, a), (-Q(trace(a), 3), basis))


def outer(v):
    return matrix(lambda i, j: v[i]*v[j])


def check(a, b):
    if a != b:
        raise AssertionError((a, b))


def linear_ricci(h):
    # Differentiate the three connection terms of (58) with Hessian h.
    def dc(i, k, a, b):
        return (basis[k][a]*h[i][b] + basis[k][b]*h[i][a]
                - basis[a][b]*h[i][k])
    return matrix(lambda a, b: sum(dc(k, k, a, b) - dc(b, k, a, k) for k in I))


def gauss():
    electric = tf(((3, 1, 2), (1, -2, 4), (2, 4, 1)))
    shear = tf(((1, 2, 0), (2, -1, 3), (0, 3, 0)))
    grad = tf(outer((1, 2, -3)))
    count = 0
    for s, theta, pi in product((zero, shear, grad), (-2, 0, 5), (zero, grad)):
        square = tf(matrix(lambda i, j: sum(s[i][k]*s[j][k] for k in I)))
        reduced = combine((1, electric), (Q(1, 2), pi), (-Q(theta, 3), s), (1, square))
        for acc, da in product(((0, 0, 0), (2, -1, 3)), (zero, grad)):
            aa = tf(outer(acc))
            rate = combine((1, da), (-Q(2*theta, 3), s), (1, aa),
                           (-1, square), (-1, electric), (Q(1, 2), pi))
            ricci = combine((-1, rate), (-theta, s), (1, da), (1, aa), (1, pi))
            check(ricci, reduced)
            if s == zero:
                check(ricci, combine((1, electric), (Q(1, 2), pi)))
            count += 1
    return count


def profiles():
    # The four-point mixed difference is exact for quadratics, also for i=j.
    count = 0
    for a, v, k in product((0, 3), ((0, 0, 0), (1, -1, 2)), (-2, 0, 3)):
        def value(i, j, u, w):
            x = [r+1 + u*basis[i][r] + w*basis[j][r] for r in I]
            return a + sum(v[r]*x[r] + k*x[r]**2 for r in I)
        h = matrix(lambda i, j: Q(sum(u*w*value(i, j, u, w)
                                      for u, w in product((-1, 1), repeat=2)), 4))
        check(tf(h), zero)
        check(trace(h), 6*k)
        check(linear_ricci(h), combine((-8*k, basis)))
        count += 1
    return count


def modes():
    count = 0
    for q in product(range(-2, 3), repeat=3):
        h = combine((-1, outer(q)))
        symbol = tf(h)
        norm = sum(x*x for row in symbol for x in row)
        check(norm, Q(2, 3)*sum(x*x for x in q)**2)
        check(tf(linear_ricci(h)), combine((-1, symbol)))
        if q == (0, 0, 0):
            check(symbol, zero)
            continue
        # Use independent amplitudes for the two sides of (64).
        for a, b in ((3, -3), (3, 1)):
            e = combine((Q(a-b, 2), symbol))
            pi = combine((-(a+b), symbol))
            check(combine((1, e), (-Q(1, 2), pi)), combine((a, symbol)))
            r = combine((1, e), (Q(1, 2), pi))
            c = -sum(r[i][j]*symbol[i][j] for i, j in product(I, repeat=2))/norm
            check(c, b)
            check(pi == zero, -a+c == -2*a)
        count += 1
    return count


def bending():
    # z=b*tan(t), u=sin(t) gives constant density GM/b on [-1,1].
    count = 0
    for gm, b in product((0, 1, 5), (Q(1, 2), Q(2), Q(7, 3))):
        # Check the original force times dz/du at rational points on the circle.
        for u, cosine in ((Q(-3, 5), Q(4, 5)), (Q(0), Q(1)), (Q(4, 5), Q(3, 5))):
            z, radius = b*u/cosine, b/cosine
            check(radius**2, b**2 + z**2)
            force = gm*b/radius**3
            check(force * (b/cosine**3), gm/b)
        half = 2*gm/b
        curv = -half
        check(-half + curv, -4*gm/b)
        check(abs(-half + curv), 4*gm/b)
        count += 1
    return count


if __name__ == "__main__":
    print(f"PASS: {gauss()} Gauss reductions, {profiles()} kernel profiles, "
          f"{modes()} nonzero modes with two stress cases and {bending()} point-mass checks.")
