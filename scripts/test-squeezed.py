"""Exact tests of the squeezed spectrum and one-point sampling in Sec. VII.

Use the constant Laurent coefficient on the circle, without inserting the
angular moments or differentiating the power law. All arithmetic is rational.
"""
from collections import defaultdict
from fractions import Fraction as F
from itertools import permutations, product


def circle(n, order):
    # Set ell=1, t=L/ell and z=exp(i phi). The shifted spectrum divided
    # by C(ell) factors as (1-t z)^(-n/2) (1-t/z)^(-n/2).
    a = [F(1)]
    for j in range(1, order+1):
        a.append(a[-1]*(n/2+j-1)/j)
    # Each triple gives the powers of (t,z) and the coefficient.
    linear = [(1, 1, F(1, 2)), (1, -1, F(1, 2)), (2, 0, -1)]
    out = defaultdict(F)
    for (p, r, u), (q, s, v) in product(linear, repeat=2):
        for i, ai in enumerate(a):
            j = r+s+i
            if j >= 0 and p+q+i+j <= order:
                out[p+q+i+j] += u*v*ai*a[j]
    return out


def slopes():
    roots = []
    for i in range(-12, 25):
        n = F(i, 3)
        c = circle(n, 6)
        assert c[2] == F(1, 2) and c[3] == c[5] == 0
        assert c[4] == 1 - 17*n/16 + 3*n*(n+1)/16
        assert c[4] == (n-2)*(3*n-8)/16
        if c[4] == 0:
            roots.append(n)
    assert roots == [2, F(8, 3)]
    # A zero quartic coefficient need not kill higher orders.
    assert circle(F(8, 3), 6)[6] != 0


def radial():
    # C(r)=r^2 on [0,3] with a smooth bounded continuation. The angular
    # polynomial terminates at degree six for 0<=L<=2 when ell=1.
    c = circle(F(-2), 6)
    assert (c[2], c[4], c[6]) == (F(1, 2), F(7, 2), 1)
    for j in range(1, 13):
        d = F(1, 2**j)
        for tail in (0, d**6, d**10):
            # Unit lens spectrum on [0,d], plus height tail on [1,2].
            def moment(k):
                return (d**(k+1) + tail*(2**(k+1)-1))/(k+1)
            # Multiply the correction by 2 pi before comparing.
            exact = sum(v*moment(p+1) for p, v in c.items()) - moment(3)/2
            error = (exact - F(7, 2)*moment(5))/moment(5)
            ratio = (63*tail/6)/(d**2 * moment(5))
            if tail == 0:
                assert error == 3*d*d/4 and ratio == 0
            elif tail == d**6:
                assert error > 2 and ratio == F(63, 64)/d**2
            else:
                assert 0 < ratio < 63*d*d
                assert 0 < error < 200*d*d


def moments(values):
    mean = F(sum(values), len(values))
    second = F(sum(x*x for x in values), len(values))
    return mean, second, second - mean*mean


def sampling():
    # Permutations give identical marginal laws. Once a map is fixed,
    # observed directions may coincide at the source.
    skies = list(permutations((-1, 0, 3)))
    target = (F(2, 3), F(10, 3), F(26, 9))
    many = 0
    for mapping in product(range(3), repeat=3):
        samples = [tuple(sky[x] for x in mapping) for sky in skies]
        many += len(set(mapping)) < 3
        for ray in zip(*samples):
            assert moments(ray) == target
        # Parseval on the three-point circle. The zero mode can gain
        # power at the expense of the other two modes.
        def powers(s):
            x, y, z = s
            return F((x+y+z)**2, 9), F((x-y)**2+(y-z)**2+(z-x)**2, 9)
        zero, rest = zip(*(powers(s) for s in samples))
        assert (sum(zero) + sum(rest))/len(skies) == target[1]
        if len(set(mapping)) == 1:
            assert sum(rest) == 0 and moments(samples[0])[1] != target[1]
    assert many == 21
    # Selecting the brightest position depends on the field.
    assert moments([max(s) for s in skies]) == (3, 9, 0)


def geometry():
    # A critical point need not give multiple preimages. A fold does.
    for j in range(1, 9):
        x = F(1, j)
        assert (-x)**2 == x**2 and (-x)**3 < 0 < x**3
        # Translation has unit Jacobian for every shift. The second
        # Taylor polynomial of T(t)=t^3 at zero misses the cubic term.
        assert (1+x)-x == 1 and x**3 != 0


if __name__ == "__main__":
    slopes()
    radial()
    sampling()
    geometry()
    print("PASS: 37 slopes, 36 radial cases, 27 maps including 21 non-injective maps, "
          "and 8 geometry controls.")
