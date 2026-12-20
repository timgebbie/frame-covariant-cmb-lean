"""Exact local checks for Secs. II E–F, V4-021–026. No field evolution is assumed."""
from fractions import Fraction as Q
from itertools import product

I = range(3)
axes = tuple(tuple(int(i == j) for j in I) for i in I)
directions = axes + ((Q(2, 3), Q(-2, 3), Q(1, 3)), (0, Q(3, 5), Q(4, 5)))


def dot(x, y):
    return sum(a*b for a, b in zip(x, y))


def combine(*terms):
    return tuple(sum(a*v[i] for a, v in terms) for i in I)


def act(M, x):
    return tuple(dot(row, x) for row in M)


def cross(x, y):
    return tuple(x[i]*y[j]-x[j]*y[i] for i, j in ((1, 2), (2, 0), (0, 1)))


def screen(e, x):
    return combine((1, x), (-dot(e, x), e))


def rates():
    # L_ij = D_j v_i. Test every gradient component, including pure
    # rotation and dilation, in a fixed positively oriented triad.
    matrices = [tuple(tuple(int(i == r and j == s) for j in I) for i in I)
                for r, s in product(I, repeat=2)]
    matrices.extend([axes, ((0, -1, 0), (1, 0, 0), (0, 0, 0))])
    v, du = (1, -2, 3), (2, 1, -1)
    count = 0
    for L, e, H in product(matrices, directions, (-1, 0, Q(2, 3))):
        tr = sum(L[i][i] for i in I)
        S = tuple(tuple(Q(L[i][j]+L[j][i], 2)-Q(tr*axes[i][j], 3)
                        for j in I) for i in I)
        curl = (L[2][1]-L[1][2], L[0][2]-L[2][0], L[1][0]-L[0][1])
        dw = combine((Q(-1, 2), curl))
        da = combine((1, du), (H, v))
        raw = combine((1, da), (1, act(S, e)), (1, cross(e, dw)))
        along = combine((1, du), (1, act(L, e)), (H, v))
        assert raw == combine((1, along), (-Q(tr, 3), e))
        assert screen(e, raw) == screen(e, along)
        assert screen(e, screen(e, raw)) == screen(e, raw)
        if L == matrices[-1] and e == axes[0]:
            assert act(S, e) == (0, 0, 0) and cross(e, dw) == axes[1]
        count += 1
    return count


def endpoints():
    # Along one null ray use piecewise constant intermediate observers.
    # A scalar source f' = 1+2t is integrated in the same parameter t.
    count = 0
    for sign, E, N, offset in product((-1, 1), (1, 3), (2, 3, 5), range(4)):
        value = Q(E**2)
        energy, previous = Q(E), Q(1)
        for j in range(N):
            r = Q((j+offset) % 5-2, 5)
            D = (1-sign*r)/(1+sign*r)
            energy *= D/previous
            assert energy == E*D
            previous = D
            a, b = Q(j, N), Q(j+1, N)
            value += (b-a)*(1+a+b)
        assert energy/previous == E and value == E**2+2
        assert 2*energy/previous != E  # a different physical receiver
        assert value+1 != E**2+2       # a different integrated source
        count += 1
    return count


def scalar_choices():
    count = 0
    for k, e, m in product(directions, directions, (1, 3, 9)):
        # v = k_hat/m, physical wavenumber m, unit derivative of profile.
        v = combine((Q(1, m), k))
        shear = combine((m*dot(k, e), v), (Q(-1, 3), e))
        assert screen(e, shear) == combine((dot(k, e), screen(e, k)))
        assert dot(v, v) == Q(1, m*m) and m*m*dot(v, v) == 1
        du, H = e, Q(4, 5)
        newtonian = combine((-1, du), (-H, v))
        assert combine((1, newtonian), (1, du), (H, v)) == (0, 0, 0)
        count += 1
    return count


def weyl():
    # Pure electric diagonal data. Use the six antisymmetric index pairs
    # (i,0) and (j,k) cyclic. On these pairs C is diagonal with entries
    # (E1,E2,E3,-E1,-E2,-E3). Compute both projections in a boosted tetrad.
    pairs = ((1, 0), (2, 0), (3, 0), (2, 3), (3, 1), (1, 2))

    def wedge(x, y):
        return tuple(x[i]*y[j]-x[j]*y[i] for i, j in pairs)

    count = 0
    for t, axis, r in product((Q(1, 8), Q(1, 4), Q(1, 2)), I, (-1, 0, 1)):
        E = tuple(t*(3*axes[axis][i]-1) for i in I)
        w = r*t
        c, s = (1+w*w)/(1-w*w), 2*w/(1-w*w)
        assert c*c-s*s == 1
        frame = ((c, s, 0, 0), (s, c, 0, 0), (0, 0, 1, 0), (0, 0, 0, 1))
        B = [wedge(frame[i], frame[j]) for i, j in pairs]
        weights = E+tuple(-x for x in E)
        C = [[sum(a*b*d for a, b, d in zip(x, y, weights)) for y in B] for x in B]
        electric = [row[:3] for row in C[:3]]
        magnetic = [row[:3] for row in C[3:]]
        for A in (electric, magnetic):
            assert sum(A[i][i] for i in I) == 0
            assert all(A[i][j] == A[j][i] for i, j in product(I, repeat=2))
        assert all(C[i+3][j+3] == -electric[i][j] for i, j in product(I, repeat=2))
        assert sum(electric[i][j]**2-magnetic[i][j]**2
                   for i, j in product(I, repeat=2)) == dot(E, E)
        assert sum(electric[i][j]*magnetic[i][j] for i, j in product(I, repeat=2)) == 0
        h = magnetic[1][2]
        assert h == c*s*(E[2]-E[1])
        assert (h == 0) == (axis == 0 or r == 0)
        assert h/t**2 == 2*r*(1+w*w)/(1-w*w)**2 * ((E[2]-E[1])/t)
        assert all(magnetic[i][j] == 0 for i, j in product(I, repeat=2)
                   if {i, j} != {1, 2})
        count += 1
    return count


def tensor():
    # Two transverse shears in each of two orthonormal triads. Compare
    # Cartesian differentiation of Re[(p.x + i q.x)^n] with direct
    # coefficient extraction along the projected shear direction.
    triads = (axes, ((Q(2, 3), Q(-2, 3), Q(1, 3)),
                     (Q(1, 3), Q(2, 3), Q(2, 3)),
                     (Q(-2, 3), Q(-1, 3), Q(2, 3))))
    count = 0
    for (p, q, k), a, b in product(triads, (0, 1), (0, 1)):
        if not a and not b:
            continue
        assert cross(p, q) == k and dot(p, q) == 0
        def shear(x):
            u, v = dot(p, x), dot(q, x)
            return combine((a*u+b*v, p), (b*u-a*v, q))
        assert shear(k) == (0, 0, 0)
        assert sum(shear(x)[i] for i, x in enumerate(axes)) == 0
        for e in directions:
            d = screen(e, shear(e))
            assert dot(e, d) == 0
            x, y, u, v = dot(p, e), dot(q, e), dot(p, d), dot(q, d)
            real, imag, dr, di = 1, 0, 0, 0
            for n in range(1, 10):
                previous = real*u-imag*v
                dr, di = dr*x-di*y+real*u-imag*v, dr*y+di*x+real*v+imag*u
                real, imag = real*x-imag*y, real*y+imag*x
                if n >= 2:
                    assert dr == n*previous
                    if n == 2:
                        assert dr == 2*(x*u-y*v)
                    count += 1
    return count


if __name__ == "__main__":
    print(f"PASS: {rates()} rate shifts, {endpoints()} endpoint paths, "
          f"{scalar_choices()} scalar choices, {weyl()} Weyl projections "
          f"and {tensor()} tensor derivatives.")
