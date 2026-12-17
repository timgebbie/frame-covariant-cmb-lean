"""App. D, Eqs. (D1)–(D5). Use rational first variations in a parallel frame."""
from fractions import Fraction as Q
from itertools import product
from typing import NamedTuple


class Jet(NamedTuple):
    """Value and derivative in the family parameter, distinct from affine time."""
    x: Q
    dx: Q = Q(0)

    def __add__(a, b):
        return Jet(a.x+b.x, a.dx+b.dx)

    def __neg__(a):
        return Jet(-a.x, -a.dx)

    def __sub__(a, b):
        return a + (-b)

    def __mul__(a, b):
        return Jet(a.x*b.x, a.dx*b.x+a.x*b.dx)

    def __truediv__(a, b):
        x = Q(a.x, b.x)
        return Jet(x, (a.dx-x*b.dx)/b.x)


def add(a, b):
    return tuple(x+y for x, y in zip(a, b, strict=True))


def scale(c, a):
    return tuple(c*x for x in a)


def sub(a, b):
    return tuple(x-y for x, y in zip(a, b, strict=True))


def dot(a, b):
    x, y, z = (u*v for u, v in zip(a, b, strict=True))
    return x+y+z


def g(a, b):
    return dot(a[1:], b[1:]) - a[0]*b[0]


def screen(n, a):
    return sub(a, scale(dot(n, a), n))


def apply(D, a):
    return tuple(dot(row, a) for row in D)


def cross(a, b):
    return tuple(a[i]*b[j]-a[j]*b[i] for i, j in ((1, 2), (2, 0), (0, 1)))


zero = (0, 0, 0)
axes = ((1, 0, 0), (0, 1, 0), (0, 0, 1))
directions = (*axes, (Q(3, 5), Q(-4, 5), 0), (Q(2, 3), Q(1, 3), Q(-2, 3)))
energies = (Q(1), Q(7, 3))
grad = ((1, 2, -1), (-3, 0, 4), (2, 1, -2))
stationary = (zero, zero, zero)


def boosts():
    count = 0
    for E, n, axis, speed in product(energies, directions, axes, (Q(-3, 5), Q(3, 5))):
        p = scale(E, (1, *n))
        v = scale(speed, axis)
        gamma = Q(5, 4)
        U = scale(gamma, (1, *v))
        energy = -g(U, p)
        e = sub(scale(1/energy, p), U)
        assert energy == gamma*E*(1-dot(v, n)) > 0
        assert g(U, U) == -1 and g(U, e) == 0 and g(e, e) == 1
        assert scale(energy, add(U, e)) == p
        count += 1
    return count


def ray(p, H, w, du, D):
    # In a parallel frame the affine derivative of p vanishes. The time
    # component of a = ∇ₚU enforces g(U,a)=0 for the perturbed observer.
    U = (Jet(1), *(Jet(0, x) for x in w))
    X = tuple(y.x for y in p[1:])
    da = add(scale(p[0].x, du), apply(D, X))
    a = (Jet(0, H*dot(w, X)), *(Jet(H)*y+Jet(0, z) for y, z in zip(p[1:], da)))
    E = -g(U, p)
    e = sub(scale(Jet(1)/E, p), U)
    assert g(U, a) == g(U, e) == Jet(0) and g(e, e) == Jet(1)
    Ep = -g(p, a)
    R = sub(scale(-Ep/(E*E), p), a)
    assert g(U, R) == -g(e, a) == Ep/E and g(e, R) == Jet(0)
    assert g(U, R).x == -E.x*H
    projected = add(R, scale(g(U, R), U))
    K = scale(Jet(-1)/E, projected)
    assert g(U, K) == g(e, K) == Jet(0) and all(x.x == 0 for x in K)
    return E, e, R, projected, K


def kinematic(n, H, v, du, D):
    # Independently form acceleration, trace-free shear and vorticity.
    curl = (D[2][1]-D[1][2], D[0][2]-D[2][0], D[1][0]-D[0][1])
    trace = sum(D[i][i] for i in range(3))
    sym = scale(Q(1, 2), add(apply(D, n), apply(tuple(zip(*D)), n)))
    shear = sub(sym, scale(Q(trace, 3), n))
    acc = add(du, scale(H, v))
    return screen(n, sub(add(acc, shear), scale(Q(1, 2), cross(n, curl))))


def rates():
    count = missed = 0
    w0, du0 = (2, -1, 1), (-1, 3, 2)
    Hs = (Q(-2), Q(0), Q(2, 3))
    for E, n, H, vary in product(energies, directions, Hs, (False, True)):
        b = screen(n, (1, -2, 3)) if vary else zero
        p = scale(Jet(E, Q(1, 2) if vary else 0),
                  (Jet(1), *(Jet(x, y) for x, y in zip(n, b))))
        assert g(p, p) == Jet(0)
        F = ray(p, H, w0, du0, grad)
        for v, du, D in ((n, zero, stationary), (axes[0], zero, stationary),
                         (zero, zero, axes), (zero, axes[1], stationary),
                         (zero, zero, grad), ((-2, 1, 3), (2, 3, -1), grad)):
            G = ray(p, H, add(w0, v), add(du0, du), tuple(map(add, grad, D)))
            assert G[0].dx-F[0].dx == -E*dot(v, n)
            de, dR, dhR, dK = (tuple(y.dx-x.dx for x, y in zip(f, h))
                               for f, h in zip(F[1:], G[1:]))
            assert de == sub(scale(dot(v, n), (1, *n)), (0, *v))
            assert de[1:] == scale(-1, screen(n, v))
            fixed, moving, shift = (screen(n, x[1:]) for x in (dR, dhR, dK))
            along = screen(n, add(du, apply(D, n)))
            hubble = scale(H, screen(n, v))
            assert fixed == scale(-E, along)
            assert sub(moving, fixed) == scale(-E, hubble)
            assert shift == add(along, hubble) == kinematic(n, H, v, du, D)
            if hubble != zero:
                assert shift != scale(-1/E, fixed)
                missed += 1
            count += 1
    return count, missed


if __name__ == "__main__":
    comparisons, missed = rates()
    print(f"PASS: {boosts()} finite boosts, {comparisons} paired ray variations "
          f"and {missed} nonzero fixed-projector discrepancies.")
