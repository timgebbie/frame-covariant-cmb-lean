"""Sec. VII–VIII checks. These finite examples do not evolve a hierarchy."""
from argparse import ArgumentParser
from collections import defaultdict
from fractions import Fraction as F
from hashlib import sha256
from itertools import permutations, product
from pathlib import Path


def redistribution():
    # Real source with unit power at (+/-1,0). Four lens modes have
    # unit power on the coordinate axes. Unit Fourier sum weights.
    lens = [(1, 0), (-1, 0), (0, 1), (0, -1)]
    R = F(sum(x*x+y*y for x, y in lens), 2)
    delta = defaultdict(int)
    for p in (-1, 1):
        for x, y in lens:
            delta[p+x, y] += (p*x)**2
        delta[p, 0] -= p*p*R
    assert {k: v for k, v in delta.items() if v} == {
        (-2, 0): 1, (-1, 0): -2, (0, 0): 2, (1, 0): -2, (2, 0): 1}
    assert sum(delta.values()) == 0


def boost(k, axis, v):
    # Passive coordinate change of a null momentum, c=1.
    gamma = F(5, 4) if abs(v) == F(3, 5) else F(13, 12)
    assert gamma**2 * (1-v*v) == 1
    out = list(k)
    out[0] = gamma*(k[0] - v*k[axis])
    out[axis] = gamma*(k[axis] - v*k[0])
    assert out[0] > 0 and out[0]**2 == sum(x*x for x in out[1:])
    return tuple(out)


def endpoints():
    count = 0
    for xyz, (i, j, r), sign in product(permutations((0, 3, 4)),
                                        permutations((1, 2, 3)), (-1, 1)):
        k = (5, *xyz)
        v, w = sign*F(3, 5), F(5, 13)
        direct = boost(k, r, w)
        first = boost(k, i, v)
        second = boost(first, j, w)
        # Return in reverse order, retaining the receiver boost.
        back = boost(boost(second, j, -w), i, -v)
        assert boost(back, r, w) == direct
        wrong = boost(boost(second, i, -v), j, -w)
        assert wrong != k
        count += 1
    return count


def mul_x(poly):
    return [F(0)] + poly


def difference(p, q):
    out = p.copy()
    for j, a in enumerate(q):
        out[j] -= a
    return out


def inner(p, q):
    return sum(F(2, i+j+1)*a*b for i, a in enumerate(p)
               for j, b in enumerate(q) if (i+j) % 2 == 0)


def truncation():
    # At cut N=n-1 the discarded mode P_n has a nonzero projection
    # back into rank N under (1-x^2) d/dx. Integrate monomials directly.
    lower, current = [F(1)], [F(0), F(1)]
    for n in range(1, 18):
        derivative = [j*a for j, a in enumerate(current) if j]
        negative = difference(mul_x(mul_x(derivative)), derivative)
        projected = -inner(negative, lower) / inner(lower, lower)
        assert inner(current, lower) == 0
        assert projected == F(n*(n+1), 2*n+1)
        numerator = difference([(2*n+1)*a for a in mul_x(current)],
                               [n*a for a in lower])
        lower, current = current, [a/(n+1) for a in numerator]


def companion(root):
    # Optional independent checkout of the reproducibility repository
    # at 12796a19f7a920608a0538f90bf7fdb7ef72e727 without CRLF conversion.
    manifest = (root / "FILE-MANIFEST-SHA256.txt").read_bytes()
    assert sha256(manifest).hexdigest() == (
        "0458f2f6bed6a128c59fe0e98340ea22547599a320e52d76702447c04c0a06c4")
    hashes = {row[66:]: row[:64] for row in manifest.decode().splitlines()}
    assert len(hashes) == 122
    selected = (
        "scripts/figure_f1_appendix_f.py",
        "scripts/figure_f3_angular_spectrum.py",
        "scripts/figure_f4_correlation.py",
        "functions/frames.py",
        "tests/test_frames.py",
        "provenance/conventions.md",
        "SUPPLEMENTARY-MATERIAL-v1.0.0.tex",
        "RELEASE-NOTES-v1.0.0.md",
        "provenance/AI-PROVENANCE-v1.md",
        "source/README.md",
    )
    for path in selected:
        assert sha256((root / path).read_bytes()).hexdigest() == hashes[path], path
    assert {p for p in hashes if p.startswith("scripts/figure_")} == set(selected[:3])
    assert not any("figures/" + stem + ".pdf" in hashes for stem in
                   ("efficiency", "two_halves", "threadings_residual"))
    print("PASS: 122 companion manifest entries and 10 selected file digests.")


if __name__ == "__main__":
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("--companion", type=Path, help="optional v1.0.0 companion checkout")
    args = parser.parse_args()
    redistribution()
    count = endpoints()
    truncation()
    print(f"PASS: five changed modes, {count} frame comparisons and 17 truncation checks.")
    if args.companion:
        companion(args.companion)
