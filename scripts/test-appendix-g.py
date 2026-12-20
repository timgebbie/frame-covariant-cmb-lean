"""App. G, Table IV. Exact tests of the nine arguments and the scope of T20."""
from fractions import Fraction as Q
from itertools import product


def dot(a, b):
    return sum(x*y for x, y in zip(a, b, strict=True))


def axis(i):
    return tuple(int(i == j) for j in range(9))


def second(f):
    # Coefficient of t² for polynomials of degree at most five.
    even1 = f(1)+f(-1)-2*f(0)
    even2 = f(2)+f(-2)-2*f(0)
    return Q(16*even1-even2, 24)


def maps():
    # Differentiate a coupled quadratic field at a nonzero base point.
    # This tests the chart expansion, independently of the low-rank hypothesis.
    x = (1, -1, 2, 1, -2, 3, 2, 1, -3)
    y = (2, -1, 0, 3, 1, 1, -2, 1, 4)
    z = (1, 1, 2, -2, 3, 1, -1, 0, 2)
    shifts = [axis(i) for i in range(9)]+[y, z, x]
    count = 0
    for n, v, w, sources in product((2, 13, 89), shifts, (y, z), ((0, 0), (7, -2))):
        a = (n, 2*n, -3, 1, 2, 3, -n, n, -1)
        emission, collision = sources

        def field(p):
            return dot(a, p)+dot(y, p)*dot(z, p)

        def sample(t):
            p = tuple(x[i]+t*v[i]+t*t*w[i] for i in range(9))
            return t*field(p)+t*t*(emission+collision)

        gradient = tuple(Q(field(tuple(x[j]+int(i == j) for j in range(9))) -
                           field(tuple(x[j]-int(i == j) for j in range(9))), 2)
                         for i in range(9))
        mixed = second(sample)-emission-collision
        screen = sum(gradient[i]*v[i] for i in (0, 1, 6, 7))
        rest = sum(gradient[i]*v[i] for i in (2, 3, 4, 5, 8))
        assert mixed == screen+rest
        assert mixed == dot(a, v)+dot(y, x)*dot(z, v)+dot(z, x)*dot(y, v)
        count += 1
    return count


def sources():
    # Transverse impulses at r. A source sees only foreground lenses.
    # Sum a two-component displacement before dividing by each distance.
    count = 0
    for s, far, r in product((2, 3, 5), (7, 9), range(1, 11)):
        g = (2, -3)
        def response(distance):
            return tuple(-Q(max(distance-r, 0)*a, distance) for a in g)
        near, last = response(s), response(far)
        if r < s:
            assert tuple(x-y for x, y in zip(near, last)) == tuple(
                a*r*(Q(1, s)-Q(1, far)) for a in g)
        elif r < far:
            assert near == (0, 0) and last != (0, 0)
        else:
            assert near == last == (0, 0)
        count += 1
    return count


def intrinsic():
    # At e=(0,0,1) follow e cos(t)+u sin(t) for u along either tangent.
    # Dipole p and symmetric trace-free quadrupole S are independent.
    count = 0
    peak = 0
    for b, d, c, h in product(range(-2, 3), range(-2, 3), (-3, 7), (-5, 1)):
        p = (b, -b, c)
        S = ((h, 1, d), (1, c, -d), (d, -d, -h-c))
        for i in (0, 1):
            slope = p[i]+S[i][2]+S[2][i]
            assert slope == (-1)**i*(b+2*d)
            assert abs(slope) <= 3*max(abs(b), abs(d))
            peak = max(peak, abs(slope))
            count += 1
    assert peak == 6
    return count


def rank_controls():
    count = 0
    previous_ratio, previous_slope = 1, 0
    for m in (2, 4, 8, 16, 32):
        n = m*m
        # Bounded fields sin(n*x_perp + m*chi) have increasingly
        # transverse wavevectors but unbounded radial slope at zero.
        wave = (n, 0, m)
        radial = dot(wave, (0, 0, 1))
        ratio = Q(radial, wave[0])
        assert ratio < previous_ratio and radial > previous_slope
        previous_ratio, previous_slope = ratio, radial
        for i in (2, 3, 4, 5, 8):
            # Slope of sin(n*x_i) at zero. For the intrinsic axes
            # n*sin(x_i) gives the same slope even at frequency one.
            v = axis(i)
            slope = tuple(n*a for a in v)
            pair = sum(slope[j]*v[j] for j in (0, 1, 6, 7))
            assert Q(dot(v, slope)-pair, n) == 1
            count += 1
        # Two growing screen derivatives may cancel for a fixed shift.
        assert dot((n, -2*n, -n, 2*n), (2, -1, 2, -1)) == 0
        # Conversely a bounded modulation derivative need not suffice
        # if its associated displacement itself varies with rank.
        assert dot(axis(8), tuple(n*x for x in axis(8))) == n
    return count


def background():
    # A fixed-time background B(E)=E² already has a quadratic response.
    # The second-order map shift and the square of the first are distinct.
    count = 0
    for v, w in product(range(9), repeat=2):
        a, b = axis(v), axis(w)
        actual = second(lambda t: (3+t*a[5]+t*t*b[5])**2)
        assert actual == int(v == 5)+6*int(w == 5)
        count += 1
    return count


def plane_order():
    # Two scalar lenses with symmetric, noncommuting Hessians. The second
    # lens reads the position shifted by the first. No sky evolution here.
    count = 0
    for a, b, direction in product((-2, 1, 3), (-1, 2), ((1, 0), (0, 1))):
        def ray(t):
            x, y = direction
            x, y = x-t*a*x, y+t*a*y
            return x-t*b*y, y-t*b*x

        def brightness(t):
            return t*dot((2, -1), ray(t))

        x, y = direction
        born = dot((2, -1), (-a*x-b*y, a*y-b*x))
        # BA is antisymmetric. Its correction to t times the field is cubic.
        rotation = a*b*dot((2, -1), (-y, x))
        assert second(brightness) == born
        assert Q(brightness(1)-brightness(-1), 2)-dot((2, -1), direction) == rotation
        assert rotation != 0
        count += 1
    return count


if __name__ == "__main__":
    print(f"PASS: {maps()} coupled map variations, {sources()} distance tests, "
          f"{intrinsic()} intrinsic slopes, {rank_controls()} lost-bound cases, "
          f"{background()} background pairs and {plane_order()} two-plane tests.")
