"""Appendix E. Exact angular projections, flat divergence and Gauss coefficients."""
from fractions import Fraction as Q
from itertools import product
from math import factorial
from pathlib import Path
from runpy import run_path

sphere = run_path(str(Path(__file__).with_name("test-hierarchy.py")))
mean, mode, norm = (sphere[key] for key in ("mean", "mode", "norm_sq"))
I = range(3)


def matrix(f):
    return tuple(tuple(f(i, j) for j in I) for i in I)


def dot(a, b):
    return sum(x*y for x, y in zip(a, b))


def trace(A):
    return sum(A[i][i] for i in I)


def combine(*terms):
    return matrix(lambda i, j: sum(c*A[i][j] for c, A in terms))


def sandwich(P, A):
    return matrix(lambda i, j: sum(P[i][r]*A[r][s]*P[j][s] for r in I for s in I))


identity = matrix(lambda i, j: int(i == j))
zero = matrix(lambda i, j: 0)
plus = ((1, 0, 0), (0, -1, 0), (0, 0, 0))
cross = ((0, 1, 0), (1, 0, 0), (0, 0, 0))


def stf(A):
    # All inputs here are symmetric.
    return combine((1, A), (-Q(trace(A), 3), identity))


def tt(k, A):
    P = matrix(lambda i, j: identity[i][j]-Q(k[i]*k[j], dot(k, k)))
    B = sandwich(P, A)
    return combine((1, B), (-Q(trace(B), 2), P))


def project(S, n, l, sine):
    # Direct sphere integral against Re or Im (x+iy)^l for input Re (x+iy)^n.
    # Terms odd in z vanish. Keep the redshift and angular integrals separate.
    xx, xy, yy, zz = S[0][0], S[0][1], S[1][1], S[2][2]
    red = angular = 0
    for i, j, c in mode(n):
        for u, v, d in mode(l, sine):
            a, b = i+u, j+v
            radial = (xx*mean(a+2, b, 0)+2*xy*mean(a+1, b+1, 0)
                      + yy*mean(a, b+2, 0)+zz*mean(a, b, 2))
            direct = (i*xx+j*yy)*mean(a, b, 0)
            if i:
                direct += i*xy*mean(a-1, b+1, 0)
            if j:
                direct += j*xy*mean(a+1, b-1, 0)
            red += 4*c*d*radial
            angular += c*d*(n*radial-direct)
    scale = Q(sphere["odd_product"](2*l+1), factorial(l))
    return red*scale, angular*scale


def angular_rows():
    count = 0
    for k, seed in product(((1, 2, 3), (-2, 3, 1)), (plus, cross)):
        S = tt(k, seed)
        assert trace(S) == 0 and all(dot(row, k) == 0 for row in S)
        x, y, z = S[0][0], S[1][1], S[0][1]
        # Against a trace-free test, contract the raw tensors before detracing.
        for l in range(4, 11):
            q = Q(l, 2*l+3)
            c = Q((l+1)*(l+2), (2*l+3)*(2*l+5))
            for n, sine, pairing, red, angle in (
                (l-2, False, (x-y)*norm(l-2), 4, l-2),
                (l-2, True, 2*z*norm(l-2), 4, l-2),
                (l, False, (x+y)*Q(norm(l), 2), 8*q, -3*q),
                (l+2, False, (x-y)*norm(l), 4*c, -(l+3)*c),
                (l+2, True, -2*z*norm(l), 4*c, -(l+3)*c),
            ):
                assert pairing != 0
                assert project(S, n, l, sine) == (red*pairing, angle*pairing)
                count += 1
    return count


def divergence():
    count = 0
    for k in product(range(-2, 3), repeat=3):
        # Fourier coefficient of the trace-free Hessian for unit amplitude.
        B = stf(matrix(lambda i, j: -k[i]*k[j]))
        if k == (0, 0, 0):
            assert B == zero
            continue
        # Remove the common i from the Fourier divergence.
        div = tuple(dot(row, k) for row in B)
        assert div == tuple(-Q(2, 3)*dot(k, k)*x for x in k)
        assert dot(div, div) > 0 and tt(k, B) == zero
        # For k along an xy diagonal, the plus seed has zero TT projection.
        T = tt(k, plus)
        if T == zero:
            assert k[2] == 0 and abs(k[0]) == abs(k[1])
            T = tt(k, cross)
        assert T != zero and tt(k, T) == T and trace(T) == 0
        assert all(dot(row, k) == 0 for row in T)
        count += 1
    return count


def curvature():
    count = mixed = 0
    E = ((2, 1, 3), (1, -3, 2), (3, 2, 1))
    for k, H, stress, eps in product(((0, 0, 1), (1, 2, 3), (2, -1, 2)),
                                      (Q(-2), Q(0), Q(2, 3)), (zero, cross),
                                      (Q(1, 5), Q(3, 2))):
        for S in (tt(k, plus), combine((1, plus), (1, E))):
            # Recover R by eliminating the shear rate in the two input laws.
            def ricci(t):
                shear = combine((t, S))
                square = stf(sandwich(shear, identity))
                rate = combine((-2*H, shear), (-1, square), (-t, E), (t/2, stress))
                return tt(k, combine((-1, rate), (-3*H, shear), (t, stress)))

            a, b = ricci(eps), ricci(-eps)
            linear = combine((1, tt(k, E)), (Q(1, 2), tt(k, stress)), (-H, tt(k, S)))
            quadratic = tt(k, stf(sandwich(S, identity)))
            assert combine((1, a), (-1, b)) == combine((2*eps, linear))
            assert combine((1, a), (1, b)) == combine((2*eps**2, quadratic))
            if S == tt(k, S):
                assert quadratic == zero
            else:
                mixed += quadratic != zero
            count += 1
    assert mixed > 0
    return count


if __name__ == "__main__":
    print(f"PASS: {angular_rows()} tensor shear projections, {divergence()} nonzero "
          f"divergence tests and {curvature()} projected Gauss comparisons.")
