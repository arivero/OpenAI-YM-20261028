"""Evaluate the one-plaquette SU(2) Wilson integral at nonzero hbar and g."""
from math import asin, cos, exp, isclose, log, pi, sin, sqrt

from scipy.integrate import quad
from scipy.special import ive


def mean_cost(hbar, coupling):
    scale = hbar * coupling**2
    # s=1-cos(theta). Scale the integration coordinate to resolve a sharp peak.
    width = min(scale, 1.0)
    end = min(2.0 / width, 100.0)

    def density(y):
        return sqrt(y * max(0.0, 2.0 - width * y)) * exp(-y * width / scale)

    mass = quad(density, 0, end, epsabs=1e-13, epsrel=1e-12)[0]
    moment = quad(lambda y: y * density(y), 0, end, epsabs=1e-13, epsrel=1e-12)[0]
    result = width * moment / mass
    exact = 1.0 - ive(2, 1.0 / scale) / ive(1, 1.0 / scale)
    if not isclose(result, exact, rel_tol=2e-10, abs_tol=2e-15):
        raise ArithmeticError((hbar, coupling, result, exact))
    return result


if __name__ == "__main__":
    print("hbar       g=1       g=h^(-1/4)   g=h^(-1/2)   g=h^(-3/4)")
    for hbar in (1.0, 0.1, 0.01, 0.001, 0.0001):
        readings = [mean_cost(hbar, hbar**(-power)) for power in (0, 0.25, 0.5, 0.75)]
        print(f"{hbar:7g}   " + "    ".join(f"{value:10.7f}" for value in readings))

    # Full periodic SU(2) bounds at R=kappa=g_D^2=hbar_0=1, D=5.
    spacing = 1e-4
    radius = 0.01
    angle = 2 * asin(radius / 2)
    ball_volume = (angle - sin(angle) * cos(angle)) / pi
    strong_beta = spacing / sqrt(spacing)
    weak_beta = spacing / spacing**2
    strong_lower = exp(-16 * strong_beta)
    weak_upper = 8 * radius**2 - log(ball_volume) / (2 * weak_beta)
    print(f"D=5, a={spacing:g}, hbar=a^(1/2): full-torus mean cost >= {strong_lower:.9f}")
    print(f"D=5, a={spacing:g}, hbar=a^2:     full-torus mean cost <= {weak_upper:.9f}")
