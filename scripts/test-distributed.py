"""Independent exact controls for the nine components and distributed emission."""
from fractions import Fraction as Q
from itertools import product


def check(actual, expected):
    if actual != expected:
        raise AssertionError((actual, expected))


def variations():
    # At the origin the intrinsic directions have slopes b+2d with |b|,|d|<=1.
    # A cubic in t models a linear field evaluated on a quadratic path.
    # Extract its t^2 coefficient by symmetric evaluation at t=±1.
    count = 0
    for n in (2, 9, 64, 511):
        slopes = (n, -2*n, 2, 3, -3, -4, -n, 2*n, 5)
        for v in product((-1, 0, 1), repeat=3):
            shifts = v + v[1:] + v[:1] + v[::-1]
            residual_bound = sum(abs(shifts[i])*m for i, m in
                                 ((2, 2), (3, 3), (4, 3), (5, 4), (8, 5)))
            screen = n*(shifts[0] - 2*shifts[1] - shifts[6] + 2*shifts[7])
            for emission, collision in ((0, 0), (2*n, -3)):
                def sample(t):
                    field = 7 + sum(a*(t*d + (i+1)*t*t)
                                    for i, (a, d) in enumerate(zip(slopes, shifts)))
                    return t*field + t*t*(emission + collision)

                mixed = Q(sample(1) + sample(-1), 2) - emission - collision
                rest = (2*shifts[2] + 3*(shifts[3]-shifts[4])
                        - 4*shifts[5] + 5*shifts[8])
                check(mixed - screen, rest)
                check(abs(rest) <= residual_bound, True)
                count += 1

        # In each excluded slot a unit shift with slope n has residual/n=1.
        # For an intrinsic slot, n*sin(t) has low frequency but unbounded amplitude.
        for i in (2, 3, 4, 5, 8):
            axis = tuple(int(i == j) for j in range(9))
            full = sum(n*d*d for d in axis)
            screen = sum(n*axis[j]**2 for j in (0, 1, 6, 7))
            check(Q(full - screen, n), 1)
    return count


def moment(k, upper):
    return upper**(k+1) / (k+1)


def triangles():
    # Integrate s^p r^q (1-r/s) on 0<r<s<S. The two monomials
    # admit separate primitives in either order because p>=1.
    count = 0
    for limit, p, q in product((Q(1, 2), Q(1), Q(3)), range(1, 6), range(5)):
        def lens_first(i, j):
            return moment(i+j+1, limit)/(j+1)

        def source_first(i, j):
            return (moment(i, limit)*moment(j, limit)
                    - moment(i+j+1, limit)/(i+1))

        exact = lens_first(p, q) - lens_first(p-1, q+1)
        swapped = source_first(p, q) - source_first(p-1, q+1)
        check(exact, swapped)
        common = lens_first(p, q) - lens_first(p, q+1)/limit
        # Only change the kernel, keeping the foreground of each source.
        check(common - exact,
              limit**(p+q+2)/((q+2)*(p+q+2)*(p+q+3)))
        if (p, q) == (1, 0):
            # Normalise the source density to 2s/S^2 and set the force to one.
            check(2*exact/limit**2, limit/3)
            check(2*common/limit**2, 5*limit/12)
            # Giving every source the full path to S also adds lenses behind it.
            whole = moment(0, limit) - moment(1, limit)/limit
            check(whole, limit/2)
        count += 1
    return count


def planes():
    def weight(r, s):
        return max(Q(0), 1-Q(r, s))

    # A single foreground lens and two signed source responses.
    def response(r, far, a, b):
        separate = a*weight(r, 2) + b*weight(r, far)
        total = (a+b)*weight(r, far)
        return separate, total

    check(response(1, 4, 1, Q(-3, 4)), (Q(-1, 16), Q(3, 16)))
    check(response(1, 4, 1, -1), (Q(-1, 4), 0))
    check(response(3, 4, 1, 0), (0, Q(1, 4)))
    check(response(1, 2, 1, 2), (Q(3, 2), Q(3, 2)))


if __name__ == "__main__":
    planes()
    print(f"PASS: {variations()} mixed coefficients, 20 lost-bound controls, "
          f"{triangles()} triangular integrals and four two-plane comparisons.")
