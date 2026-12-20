"""Exact consistency checks for the six opening observations of v1.1.6."""
from fractions import Fraction as Q
from itertools import product
from math import comb


def angular():
    # On the equator use the real harmonic Re (x+i y)^n. Differentiate
    # its polynomial and compare with a rotation of the direction.
    count = 0
    for x, y in ((Q(3, 5), Q(4, 5)), (Q(-5, 13), Q(12, 13))):
        for n in range(1, 13):
            re, im = Q(1), Q(0)
            for _ in range(n):
                re, im = x*re-y*im, y*re+x*im
            # Unit x acceleration, diag(1,-1,0) shear and e cross z.
            vectors = ((1, 0), (x, -y), (y, -x))
            for a, b, w in ((1, 0, 0), (0, 1, 0), (0, 0, 1), (2, -3, 1)):
                p, q = (sum(c*u[i] for c, u in zip((a, b, w), vectors))
                        for i in (0, 1))
                radial = p*x+q*y
                dx, dy = p-radial*x, q-radial*y
                assert x*dx+y*dy == 0
                slope = Q(0)
                for j in range(0, n+1, 2):
                    term = (-1)**(j//2)*comb(n, j)*x**(n-j)*y**j
                    slope += term*((n-j)*dx/x+j*dy/y)
                assert slope == -n*im*(-a*y-2*b*x*y-w)
                # First-order kinematics and anisotropy. The background
                # has no angular slope, but redshift acts on its monopole.
                def source(t):
                    return -4*t*radial*(1+t*re)+t*t*slope
                assert (source(1)-source(-1))/2 == -4*radial
                assert (source(1)+source(-1))/2 == slope-4*radial*re
                count += 1
    return count


def read(p, axis, sign):
    # Change orthonormal components with speed ±3/5, then split the photon.
    a = list(p)
    a[0] = Q(5*p[0]-sign*3*p[axis], 4)
    a[axis] = Q(5*p[axis]-sign*3*p[0], 4)
    assert a[0] > 0 and sum(x*x for x in a[1:]) == a[0]**2
    return a[0], tuple(q/a[0] for q in a[1:])


def write(label):
    E, e = label
    return (E, *(E*u for u in e))


def receiver():
    count = 0
    for signs, i, j in product(product((-1, 1), repeat=3), (1, 2, 3), (1, 2, 3)):
        if i == j:
            continue
        p = (Q(3), *(Q(s*a) for s, a in zip(signs, (1, 2, 2))))
        mid = write(read(write(read(p, i, 1)), j, -1))
        restored = write(read(write(read(mid, j, 1)), i, -1))
        assert restored == p
        fixed = read(p, 3, 1)
        assert read(restored, 3, 1) == fixed
        assert read(p, 3, -1) != fixed
        count += 1
    return count


def scalar():
    count = 0
    for s, a, h in product((Q(1, 2), Q(2), Q(5)), range(-2, 3), range(-2, 3)):
        # g_A=a(1+r), g_H=h(1+r). Integrate d(r) and the weighted
        # force independently by exact Simpson quadrature.
        def d(r):
            return -(a-h)*(r+r*r/2)
        def weighted(r):
            return -(s-r)*(a-h)*(1+r)
        def integral(f):
            return s*(f(0*s)+4*f(s/2)+f(s))/6
        assert integral(d) == integral(weighted)
        assert integral(d)/s == -(a-h)*(s/2+s*s/6)
        half = -a*(s+s*s/2)
        assert (2*half == d(s)) == (h == -a)
        count += 1
    return count


def spectrum():
    # C(r)=r^4 locally on the sampled annulus. The kernel times C is a
    # polynomial of degree four in cos(phi). Eight angles integrate it exactly.
    count = 0
    for l, ratio in product((Q(1, 2), Q(1), Q(3), Q(7)), (Q(1, 2**j) for j in range(1, 10))):
        L = l*ratio
        def pair(u):
            # Average over cos(phi) = ±sqrt(u) without taking square roots.
            A, B = l*l+L*L, 2*l*L
            return (l*l*L*L*u+L**4)*(A*A+B*B*u)+4*l*L**3*A*B*u
        conv = (pair(0)+2*pair(Q(1, 2))+pair(1))/4
        loss = l*l*L*L*l**4/2
        retained = L**4*(l**4+Q(17, 16)*l*4*l**3+Q(3, 16)*l*l*12*l**2)
        assert conv-loss == retained+Q(17, 2)*l*l*L**6+L**8
        assert 0 < (conv-loss)/loss <= 20*ratio**2
        count += 1
    return count


def orders():
    # At the origin sample t*(u+g*x+h*x²/2) at x=t*d.
    # Fair signs on d remove cubic power. Two scales isolate the
    # quartic coefficient from the remaining sixth-order term.
    count = 0
    for u, g, h, radius in product((-2, 1), (-3, 0, 2), (-4, 0, 3), (1, 2)):
        def residual(t):
            def sample(d):
                x = t*d
                return t*(u+g*x+h*x*x/2)
            return ((sample(radius)**2+sample(-radius)**2)/2-t*t*u*u)/t**4
        quartic = (4*residual(Q(1))-residual(Q(2)))/3
        assert quartic == radius**2*(g*g+u*h)
        count += 1
    # Centred d correlated with the source: u=d and g=1 on the two signs.
    def dependent(t):
        return sum((t*(d+t*d))**2 for d in (-1, 1))/2
    assert (dependent(Q(1))-dependent(Q(-1)))/2 == 2
    return count


def power(v):
    # Squared four-site Fourier amplitudes, normalised to the mean square.
    a, b, c, d = v
    side = (a-c)**2+(b-d)**2
    return tuple(Q(x, 16) for x in ((a+b+c+d)**2, side, (a-b+c-d)**2, side))


def sampling():
    # Random cyclic translation gives the same one-point law at every site.
    base = (-3, -1, 1, 3)
    skies = [base[i:]+base[:i] for i in range(4)]
    changed = 0
    for mapping in product(range(4), repeat=4):
        samples = [tuple(s[i] for i in mapping) for s in skies]
        for column in zip(*samples):
            assert sum(column) == 0 and sum(x*x for x in column) == 20
        means = tuple(sum(values)/4 for values in zip(*(power(s) for s in samples)))
        assert sum(means) == 5
        changed += means != power(base)
        if mapping == (0, 0, 0, 0):
            assert means == (5, 0, 0, 0)
    # A field-dependent selector can have zero ensemble variance.
    assert {max(s) for s in skies} == {3}
    assert changed == 248
    return changed


if __name__ == "__main__":
    print(f"PASS: {angular()} angular variations, {receiver()} receiver comparisons, "
          f"{scalar()} scalar rays, {orders()} quartic coefficients, "
          f"{spectrum()} kernel checks and 256 maps "
          f"({sampling()} changed spectra).")
