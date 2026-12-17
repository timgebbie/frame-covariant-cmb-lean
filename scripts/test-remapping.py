"""Independent finite checks for Sec. VII, Eqs. (87)–(90) of v1.1.6.

The Fourier series uses unit mode weights on the two-torus. All phase
products are Gaussian integers or halves, exactly representable here.
The continuum polar normalisation is checked separately.
"""
from collections import defaultdict
from fractions import Fraction as F
from itertools import product


def potentials():
    count = 0
    for s, theta, p in product((1, 2, 5), (-2, -1, 1, 3), range(1, 7)):
        # Differentiate the closed potential for U(x) = x^p. Independently
        # integrate the two powers in -(1-r/s) U'(r theta) from 0 to s.
        dpsi = -F(s**p * theta**(p-1), p+1)
        direct = -p * theta**(p-1) * (F(s**p, p) - F(s**(p+1), s*(p+1)))
        assert dpsi == direct
        count += 1
    # A constant potential adds log(2) - inner/s in magnitude on
    # [inner, 2 inner]. These increments do not tend to zero.
    for n in range(2, 12):
        inner = F(1, 2**n)
        assert inner * (1/(2*inner) - 1) >= F(1, 4)  # lower rectangle at s = 1
    return count


def moments():
    signs = (-1, 1)
    def mean(f):
        return F(sum(f(x, y, z) for x, y, z in product(signs, repeat=3)), 8)
    assert mean(lambda x, y, z: x*y*z) == 0
    assert mean(lambda x, y, z: x*y) == 0
    assert mean(lambda x, y, z: x*(x*y)) == mean(lambda x, y, z: y*(x*y)) == 0
    assert mean(lambda x, y, z: x*y*(x*y)) == 1
    # Independent but uncentred deflection, with T = grad T = x.
    assert mean(lambda x, y, z: x*x*(1+z)) == 1
    # A rigid shift of a single mode changes phase only.
    for q in range(1, 10):
        v, w = 1j*q, -q*q/2
        assert (v*v.conjugate()).real + 2*w == 0


def annuli():
    # Compare pi R for a unit spectrum on [a,b] by integrating one
    # Cartesian component over disks, then using the radial trace.
    count = 0
    for a in range(6):
        for b in range(a+1, 7):
            # Flux of (x^3/3, 0) through each circle, divided by pi.
            # Mean cos^4 = constant term in ((z+1/z)/2)^4.
            angular = F(sum(sum(v) == 0 for v in product((-1, 1), repeat=4)), 16)
            flux = 2 * angular * (b**4 - a**4) / 3
            component = flux / 4  # Fourier measure, after multiplying R by pi
            radial = F(b**4 - a**4, 4) / 4
            assert component == radial
            count += 1
    return count


def dot(p, q):
    return p[0]*q[0] + p[1]*q[1]


def add(p, q):
    return p[0]+q[0], p[1]+q[1]


def modes(vectors, phases):
    out = {}
    for (x, y), u in zip(vectors, phases):
        out[x, y] = u
        out[-x, -y] = u.conjugate()
    return out


def power(n, scale):
    primary = [(1, 1), (2, 0)]
    lenses = [(n, 0), (0, n)]
    phases = (scale, -scale, scale*1j, -scale*1j)
    totals = defaultdict(complex)
    # Directly multiply the Fourier series for the first three fields.
    # Real and imaginary slots accumulate the square and cross separately.
    for u, v, a, b in product(phases, repeat=4):
        src = modes(primary, [u, 2*v])
        psi = modes(lenses, [a, b])
        second = defaultdict(complex)
        third = defaultdict(complex)
        for p, temp in src.items():
            for L, lens in psi.items():
                k = add(p, L)
                second[k] -= dot(p, L)*temp*lens
                for M, other in psi.items():
                    third[add(k, M)] += dot(p, L)*dot(p, M)*temp*lens*other/2
        for k in set(src) | set(second) | set(third):
            square = (second[k]*second[k].conjugate()).real
            cross = 2*(src.get(k, 0)*third[k].conjugate()).real
            totals[k] += complex(square, cross)
    # Discrete Eq. (90) from the input spectra alone. The lens second
    # moment tensor is diagonal with equal diagonal entries.
    C = modes(primary, [scale**2, 4*scale**2])
    P = modes(lenses, [scale**2, scale**2])
    R = sum(dot(L, L)*P[L] for L in P)/2
    assert R == 2*n*n*scale**2
    for k, raw in totals.items():
        gain = sum((p[0]*(k[0]-p[0]) + p[1]*(k[1]-p[1]))**2
                   * C[p]*P.get((k[0]-p[0], k[1]-p[1]), 0) for p in C)
        loss = -dot(k, k)*R*C.get(k, 0)
        assert raw/256 == complex(gain, loss)
    assert sum(totals.values()).real > 0
    assert sum(totals.values()).real == -sum(totals.values()).imag
    return totals


def main():
    count = potentials()
    moments()
    rings = annuli()
    modes_checked = 0
    for n in (1, 2, 3):
        base = power(n, 1)
        for scale in (-2, 3):
            assert power(n, scale) == {k: scale**4*v for k, v in base.items()}
        modes_checked += 3*len(base)
    print(f"PASS: {count} potential derivatives, {rings} annuli, 2304 phase tuples, "
          f"{modes_checked} mode comparisons and cubic moment controls.")


if __name__ == "__main__":
    main()
