"""Exact checks for V4-014–018. The derivative data need no preferred axis."""
from collections import defaultdict
from fractions import Fraction as F
from functools import lru_cache
from itertools import product
from math import comb


def orders():
    # The rank is independent of the magnitude assigned to each factor.
    for m in range(2, 18):
        eps = F(1, m)
        assert [eps*eps*n for n in (1, m, m*m)] == [eps**2, eps, 1]
    return 16


# A symmetric tensor is represented by its diagonal polynomial in a
# dummy vector. D_i below differentiates the field, not that vector.
def shift(alpha, i, step):
    return tuple(x + (step if i == j else 0) for j, x in enumerate(alpha))


def add(out, p, factor=1):
    for alpha, x in p.items():
        out[alpha] += factor*x
    return {a: x for a, x in out.items() if x}


def scale(p, factor):
    return add(defaultdict(F), p, factor)


def laplace(p):
    out = defaultdict(F)
    for a, value in p.items():
        for i, m in enumerate(a):
            if m >= 2:
                out[shift(a, i, -2)] += m*(m-1)*value
    return {a: x for a, x in out.items() if x}


def pstf(p, n):
    # Harmonic projection in three dimensions, retaining every trace.
    result = defaultdict(F, p)
    factor = F(1)
    for j in range(1, n//2+1):
        p = laplace(p)
        factor /= -2*j*(2*n-2*j+1)
        term = p
        for _ in range(j):
            multiple = defaultdict(F)
            for alpha, x in term.items():
                for i in range(3):
                    multiple[shift(alpha, i, 2)] += x
            term = multiple
        add(result, term, factor)
    assert not laplace(result)
    return {a: x for a, x in result.items() if x}


def modes(k, seed):
    if k <= 0:
        raise ValueError("The physical wavenumber must be positive")

    @lru_cache(None)
    def jet(a, b, c):
        # Free values at z-orders zero and one. Differentiated Helmholtz
        # fixes the remaining symmetric spatial derivatives at the point.
        if c < 2:
            return F((seed*(3*a+5*b+7*c+1)+a*b+2*a*a) % 19 - 9, 3+a+b+c)
        return (-k*k*jet(a, b, c-2) - jet(a+2, b, c-2) - jet(a, b+2, c-2))

    def raw(n, direction=None):
        out = {}
        for a in range(n+1):
            for b in range(n-a+1):
                index = (a, b, n-a-b)
                entry = index if direction is None else shift(index, direction, 1)
                out[index] = comb(n, a)*comb(n-a, b)*jet(*entry)
        return out

    def harmonic(n, direction=None):
        return scale(pstf(raw(n, direction), n), (-k)**(-n))

    for n in range(9):
        grad, div = defaultdict(F), defaultdict(F)
        for i in range(3):
            for alpha, x in harmonic(n, i).items():
                grad[shift(alpha, i, 1)] += x
            for alpha, x in harmonic(n+1, i).items():
                if alpha[i]:
                    div[shift(alpha, i, -1)] += F(alpha[i], n+1)*x
        current, higher = harmonic(n), harmonic(n+1)
        assert current and higher
        assert pstf(grad, n+1) == scale(higher, -k)
        assert {a: x for a, x in div.items() if x} == scale(current, k*F(n+1, 2*n+1))

    # Compute the Hessian trace subtraction directly, independently of pstf.
    tr = sum(jet(*shift((0, 0, 0), i, 2)) for i in range(3))
    assert tr == -k*k*jet(0, 0, 0)
    h = raw(2)
    for i in range(3):
        h[shift((0, 0, 0), i, 2)] -= tr/3
    for amplitude in (F(-2), F(5, 3)):
        assert scale(raw(1), -amplitude) == scale(harmonic(1), k*amplitude)
        assert scale(h, -amplitude) == scale(harmonic(2), -k*k*amplitude)
    return 9


def physical_scale():
    # Differentiate q/a and the two factors of the normalised derivative
    # at fixed comoving q. Include both expansion and contraction.
    count = 0
    for q, a, adot in product((2, 5), (F(2, 3), F(1), F(7, 2)), (-2, 0, 3)):
        k, H = q/a, adot/a
        dk = -q*adot/a**2
        assert dk == -H*k
        for n in range(9):
            power, norm = a**(-n), (-k)**(-n)
            assert power*norm == F(1, (-q)**n)
            d_power = -n*adot*a**(-n-1)
            d_norm = n*dk*(-k)**(-n-1)
            assert d_power*norm + power*d_norm == 0
            count += 1
    return count


def phases():
    # Gaussian integers give exact quarter turns. Clear common denominators
    # from the neighbouring weights. Change coefficients inversely to bases.
    count = 0
    for n, left, right in product(range(1, 17), (-3, 0, 2), (-1, 0, 4)):
        p, q = n, n+1
        lo, hi = (-1j)**(n-1)*left, (-1j)**(n+1)*right
        assert (1j)**(n-1)*lo == left and (1j)**(n+1)*hi == right
        converted = (-1j)**n*(p*left-q*right)
        assert converted == -1j*(p*lo+q*hi)
        if right:
            assert converted != -1j*(p*lo-q*hi)
        count += 1
    return count


if __name__ == "__main__":
    try:
        modes(F(0), 1)
    except ValueError:
        pass
    else:
        raise AssertionError("zero mode admitted")
    pairs = sum(modes(k, s) for k, s in product((F(1, 2), F(1), F(5, 3)), (2, 7)))
    print(f"PASS: {orders()} order checks, {pairs} gradient/divergence pairs, "
          f"12 scalar sign pairs, {physical_scale()} scale checks, "
          f"{phases()} phase conversions and zero-mode rejection.")
