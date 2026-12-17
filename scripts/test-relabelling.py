"""Independent boost, angular-label and screen checks for v1.1.6 Sec. VI B."""
from fractions import Fraction as Q
from itertools import product
from pathlib import Path
from runpy import run_path


def check(a, b):
    if a != b:
        raise AssertionError((a, b))


def slope(f, expected):
    h = Q(1, 10**7)
    actual = (f(h)-f(-h))/(2*h)
    if abs(actual-expected) > Q(1, 10**10):
        raise AssertionError((actual, expected))


def boost(t):
    # Rational unit hyperbola. The speed has derivative one at zero.
    a = t*t/4
    return t/(1+a), (1+a)/(1-a)


def transform(t, mu):
    v, gamma = boost(t)
    return (mu-v)/(1-v*mu), gamma*(1-v*mu)


def sky(mu):
    return Q(1, 10) + mu/7 - mu**3/9


def labels():
    count = 0
    for mu, rho in product(map(Q, (-1, '-3/5', 0, '2/3', 1)), (Q(0), Q(1, 5))):
        def fixed(t, x):
            original, inverse = transform(-t, x)
            return (1+rho*t)*(1+sky(original))/inverse - 1

        common = (rho-mu)*(1+sky(mu))
        angular = (1-mu**2)*(Q(1, 7)-mu**2/3)
        slope(lambda t: transform(t, mu)[0], -(1-mu**2))
        slope(lambda t: fixed(t, transform(t, mu)[0]), common)
        slope(lambda t: fixed(t, mu), common+angular)
        for t in (Q(-1), Q(-1, 3), Q(0), Q(2, 3)):
            x, d = transform(t, mu)
            check(d > 0, True)
            check(transform(-t, x), (mu, 1/d))
            check(fixed(t, x), (1+rho*t)*d*(1+sky(mu))-1)
            # f(E)=1+E on [1,2], zero elsewhere. Integrate after changing
            # both endpoints and the argument of f to the boosted energy.
            moment = (2**4-1)*Q(1, 4) + (2**5-1)*Q(1, 5)
            shifted = ((2*d)**4-d**4)/4 + ((2*d)**5-d**5)/(5*d)
            check(shifted, d**4*moment)
            count += 1
    return count


def modes():
    data = run_path(str(Path(__file__).with_name("test-aligned.py")))
    legendre, project = data["legendre"], data["projection"]

    def multiply_mu(l, n):
        return (2*l+1)*sum(a*b*Q(1, i+j+2) for i, a in legendre(l)
                           for j, b in legendre(n) if (i+j) % 2)

    count = 0
    for l in range(1, 11):
        # The additive common-label term is -mu per unit velocity.
        check(multiply_mu(l, 0), int(l == 1))
        for n in range(13):
            # Convert the lower raised product and upper contraction to
            # ordinary Legendre coefficients on a common axis.
            lower = -(l-1)*Q(l, 2*l-1)
            upper = Q((l+1)*(l+2), 2*l+3)
            expected = {l-1: lower, l+1: upper}.get(n, 0)
            check(project(l, n, False), expected)
            count += 1
    # Changing the input by -v*mu adds +2v^2/3 to the angular P2 term.
    check(-project(2, 1, False), Q(2, 3))
    # On P2 ± P3, include Doppler modulation as well as angular mixing.
    rates = [s*(project(2, 3, False)-multiply_mu(2, 3)) for s in (1, -1)]
    check(rates, [Q(9, 7), Q(-9, 7)])
    check(sum(rates), 0)
    return count


def screens():
    # Original photon along z, observer tilt along x. Vary the observer
    # projector on R(0)=EH u and read its x component on the original screen.
    count = 0
    for energy, hubble, w, dr in product((Q(1), Q(5)), (Q(-1), Q(0), Q(2, 3)),
                                          (Q(-2), Q(0), Q(1)), (Q(-3), Q(2))):
        def moving(t):
            speed, gamma = boost(w*t)
            ux = gamma*speed
            pairing = -gamma*energy*hubble + ux*dr*t
            return dr*t + pairing*ux

        slope(moving, dr-energy*hubble*w)
        slope(lambda t: (moving(t)-dr*t)/(-energy), hubble*w)
        count += 1
    return count


if __name__ == "__main__":
    print(f"PASS: {labels()} boost cases, {modes()} angular projections, "
          f"{screens()} moving screens and dipole and power controls.")
