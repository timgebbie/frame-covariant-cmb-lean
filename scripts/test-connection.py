"""Independent finite checks of (57)–(62) and the normalisation in (70)."""
from math import exp, sqrt


def dot(x, y):
    # Bilinear extension, including complex null test vectors.
    return sum(a*b for a, b in zip(x, y))


def scale(c, v):
    return tuple(c*x for x in v)


def add(*vs):
    return tuple(map(sum, zip(*vs)))


def screen(e, g):
    return add(g, scale(-dot(e, g), e))


def close(actual, expected, tol=2e-11):
    if abs(actual - expected) > tol * max(1, abs(expected)):
        raise AssertionError((actual, expected))


def slot_sum(n, e, q, y):
    """Differentiate STF(e^n) contracted with (q+t y)^n at zero.

    Use the monic Legendre recurrence for the solid harmonic and its
    directional derivative. This retains traces of the individual terms.
    """
    a, da = dot(e, q), dot(e, y)
    b, db = dot(e, e)*dot(q, q), 2*dot(e, e)*dot(q, y)
    if n == 0:
        return 0
    p0, p, d0, d = 1, a, 0, da
    for k in range(2, n+1):
        c = (k-1)**2 / ((2*k-1)*(2*k-3))
        d0, d = d, da*p + a*d - c*(db*p0 + b*d0)
        p0, p = p, a*p - c*b*p0
    return d


def check_mode(n, e, g, q):
    # q^n is trace-free. Vary each upper slot by the three terms of (59).
    close(dot(q, q), 0)
    close(dot(e, e), 1)
    u, v, w = dot(e, q), dot(g, q), dot(g, e)
    terms = (scale(v, e), scale(w, q), scale(-u, g))
    first, middle, last = (slot_sum(n, e, q, y) for y in terms)
    total = slot_sum(n, e, q, add(*terms))
    close(total, first + middle + last)
    reduced = v*u**(n-1) if n else 0
    close(first, n*n*reduced/(2*n-1))
    close(middle, n*w*u**n)
    close(middle + last, n*(n-1)*reduced/(2*n-1))
    close(total, n*reduced)
    transverse = n*dot(q, screen(e, g))*u**(n-1) if n else 0
    close(total - transverse, n*w*u**n)

    # A varying reference amplitude prevents a spurious zero-rate pass.
    # Differentiate the lower coefficient after applying n inverse metrics.
    tau, phi, h = -0.37, 0.12, 1e-6

    def raised(t):
        f = phi + (tau + w)*t
        lower = exp(n*f)*(1 + 2*t)*u**n
        return exp(-2*f)**n * lower

    rate = exp(n*phi)*(raised(h) - raised(-h))/(2*h)
    close(rate + n*tau*u**n + total, 2*u**n + transverse, 1e-8)


def check_bending(e, g):
    # Pure curvature with gradient (1+r)g on 0 <= r <= 2.
    # Integrate the negative screen force using two Gauss nodes.
    shifts = [scale(-1-r, screen(e, g)) for r in (1-1/sqrt(3), 1+1/sqrt(3))]
    bend = scale(-1, add(*shifts))
    close(dot(e, bend), 0)
    for actual, expected in zip(bend, scale(4, screen(e, g))):
        close(actual, expected)


def main():
    modes = rays = 0
    for e in ((1, 0, 0), (0, 0, 1), (1/3, 2/3, 2/3)):
        for g in (e, screen(e, (1, -2, 3)), (2, 1, -1)):
            for q in ((1, 1j, 0), (0, 1, 1j), (1j, 0, 1)):
                for n in range(9):
                    check_mode(n, e, g, q)
                    modes += 1
            check_bending(e, g)
            rays += 1
    print(f"PASS: {modes} connection and normalisation checks, {rays} signed curvature integrals.")


if __name__ == "__main__":
    main()
