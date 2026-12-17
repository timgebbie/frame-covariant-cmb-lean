"""Exact checks of Tab. III and App. B. No Lean coefficients are imported."""
from fractions import Fraction as F
from itertools import combinations, combinations_with_replacement, permutations
from math import comb, factorial, prod


def slots(n):
    # One representative per symmetric component.
    return combinations_with_replacement(range(3), n)


def metric_insert(t, indices):
    # Symmetrise by choosing the pair occupied by the Kronecker delta.
    total = 0
    for i, j in combinations(range(len(indices)), 2):
        if indices[i] == indices[j]:
            rest = indices[:i] + indices[i+1:j] + indices[j+1:]
            total += t[rest]
    return F(total, comb(len(indices), 2))


def trace(t, indices):
    return sum(t[tuple(sorted(indices + (a, a)))] for a in range(3))


def axial(n):
    # Harmonic polynomial sum a_j (x^2+y^2)^j z^(n-2j). The Laplacian
    # fixes consecutive coefficients. Set x^2+y^2=-z^2 to normalise the
    # representative modulo metric multiples, independently of beta.
    a = [F(1)]
    for j in range(1, n//2+1):
        r = n-2*j+2
        a.append(-a[-1]*r*(r-1)/(4*j*j))
    leading = sum((-1)**j*v for j, v in enumerate(a))
    a = [v/leading for v in a]
    tensor = {}
    for ix in slots(n):
        x, y, z = (ix.count(i) for i in range(3))
        j = (x+y)//2
        multiplicity = comb(n, x)*comb(n-x, y)
        tensor[ix] = (F(0) if x%2 or y%2 else a[j]*comb(j, x//2)/multiplicity)
    if n >= 2:
        assert all(trace(tensor, ix) == 0 for ix in slots(n-2))
    # Restrict the polynomial to the unit sphere.
    coeff = [F(0)]*(n+1)
    for j, value in enumerate(a):
        for k in range(j+1):
            coeff[n-2*j+2*k] += value*comb(j, k)*(-1)**k
    return tensor, coeff


def normalisation(tensors, polys):
    for n, t in enumerate(tensors):
        beta = F(factorial(n), prod(range(1, 2*n, 2)))
        norm = sum(v*v*comb(n, ix.count(0))*comb(n-ix.count(0), ix.count(1))
                   for ix, v in t.items())
        assert norm == beta == t[(2,)*n]
        for m, p in enumerate(polys):
            # Divide the surface integral by 4 pi.
            integral = sum(u*v/(i+j+1) for i, u in enumerate(polys[n])
                           for j, v in enumerate(p) if (i+j)%2 == 0)
            assert integral == (beta*norm/(2*n+1) if n == m else 0)
        assert comb(n+2, 2) - comb(n, 2) == 2*n+1


def trace_check(tensors):
    count = 0
    for n, t in enumerate(tensors):
        m = n+2
        inserted = {ix: metric_insert(t, ix) for ix in slots(m)}
        for ix, value in t.items():
            assert trace(inserted, ix)*F(m*(m-1), 2*(2*m-1)) == value
            count += 1
    # Rank four: T = sym(h tensor h) has trace 5h/3 and double trace 5.
    h = {ix: F(ix[0] == ix[1]) for ix in slots(2)}
    T = {ix: metric_insert(h, ix) for ix in slots(4)}
    t = {ix: trace(T, ix) for ix in h}
    assert trace(t, ()) == 5
    residual = {ix: v-F(6, 7)*metric_insert(t, ix) for ix, v in T.items()}
    assert all(trace(residual, ix) == -F(5, 7)*v for ix, v in h.items())
    return count


def contractions(tensors, polys):
    for n in range(len(tensors)-2):
        for ix, v in tensors[n].items():
            assert tensors[n+1][ix+(2,)] == F(n+1, 2*n+1)*v
            assert tensors[n+2][ix+(2, 2)] == F((n+1)*(n+2), (2*n+1)*(2*n+3))*v
        # Aligned scalar contraction of the raising rule.
        lhs = [0] + polys[n]
        rhs = polys[n+1].copy()
        if n:
            for j, v in enumerate(polys[n-1]):
                rhs[j] += F(n*n, 4*n*n-1)*v
        assert lhs == rhs


def streaming(tensors):
    # Represent a real mode by its cosine and sine coefficients. The
    # derivative acts before the signed harmonic normalisation.
    count = 0
    for k in (F(1, 3), F(1), F(5, 2)):
        def dz(pair):
            a, b = pair
            return k*b, -k*a
        derivatives = [(F(2), F(3))]
        for _ in tensors:
            derivatives.append(dz(derivatives[-1]))
        # X = -A Q. Check the two signs of the scalar mode identity.
        A = F(7, 3)
        for j in range(2):
            qa = derivatives[1][j]/(-k)
            qab = derivatives[2][j]/k**2
            assert -A*derivatives[1][j] == k*A*qa
            assert -A*derivatives[2][j] == -k*k*A*qab
        for n in range(len(tensors)-1):
            for j in range(2):
                q = derivatives[n][j]/(-k)**n
                higher = derivatives[n+1][j]/(-k)**(n+1)
                assert derivatives[n+1][j]/(-k)**n == -k*higher
                for ix, v in tensors[n].items():
                    div = derivatives[n+2][j]/(-k)**(n+1)*tensors[n+1][ix+(2,)]
                    assert div == k*F(n+1, 2*n+1)*q*v
                count += 1
    return count


def gauss():
    # One PSTF component, zero shear. The same acceleration square
    # occurs in both equations. Its value must disappear on elimination.
    count = 0
    for E in (-3, 1, 4):
        for stress in (-2, 0, 5):
            for square in (-1, 0, 2):
                rate = F(5, 7)
                grad = rate - square + E - F(stress, 2)
                ricci = -rate + grad + square + stress
                assert ricci == E + F(stress, 2)
                count += 1
    return count


def photons():
    def g(x, y):
        return -x[0]*y[0] + sum(a*b for a, b in zip(x[1:], y[1:]))
    count = 0
    for spatial in permutations((0, 3, 4)):
        p = (5, *spatial)
        for a in (-3, 0, 3):
            u = (F(5, 4), F(a, 4), 0, 0) if a else (F(1), F(0), 0, 0)
            energy = -g(p, u)
            e = tuple(x/energy-y for x, y in zip(p, u))
            assert g(p, p) == 0 and g(u, u) == -1 and energy > 0
            assert g(e, u) == 0 and g(e, e) == 1
            assert g(p, p)+g(p, u)**2 == energy**2
            count += 1
    return count


if __name__ == "__main__":
    tensors, polys = zip(*(axial(n) for n in range(11)))
    normalisation(tensors, polys)
    contractions(tensors, polys)
    print(f"PASS: {photons()} photon splits, {gauss()} Gauss components, "
          f"{streaming(tensors)} real mode checks, "
          f"{len(polys)**2} angular integrals, {trace_check(tensors)} trace components "
          "and a nonzero double-trace control.")
