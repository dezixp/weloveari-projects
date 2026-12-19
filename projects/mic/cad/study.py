"""Small head sensitivity study. Run python3 study.py from cad/. No measured inputs."""

import ast
import math
from pathlib import Path
import subprocess
import tempfile

from check_fit import MODEL, openscad


def report_lines(part):
    with tempfile.TemporaryDirectory() as tmp:
        report = Path(tmp) / "study.echo"
        subprocess.run([openscad(), "--hardwarnings", "-D", 'preset="small"', "-D",
                        f'part="{part}"', "-o", report, MODEL], check=True)
        lines = report.read_text().splitlines()
    for line in lines:
        if line.startswith(("WARNING:", "ERROR:")):
            raise ValueError(line)
    return lines


def geometry():
    lines = report_lines("study")
    head, = [ast.literal_eval(line.split(" = ")[1]) for line in lines if line.startswith("ECHO: head =")]
    curves = [ast.literal_eval(line.split(" = ")[1]) for line in lines if line.startswith("ECHO: curve =")]
    return head, curves


def delta(a, b):
    return [x-y for x, y in zip(a, b)]


def bend(halves, steps=400):
    """Integrate ds and 0.5*kappa² ds. Check both one-sided curvatures at the join."""
    length = energy = peak = 0
    for points in halves:
        edges = [delta(y, x) for x, y in zip(points, points[1:])]
        for i in range(steps+1):
            t = i / steps
            u = 1-t
            v = [3*(u*u*x + 2*u*t*y + t*t*z) for x, y, z in zip(*edges)]
            acc = [6*(u*(y-x) + t*(z-y)) for x, y, z in zip(*edges)]
            speed = math.hypot(*v)
            cross = [v[j-1]*acc[j] - v[j]*acc[j-1] for j in range(3)]
            k = math.hypot(*cross) / speed**3
            ds = speed / steps * (0.5 if i in (0, steps) else 1)
            length += ds
            energy += 0.5*k*k*ds
            peak = max(peak, k)
    return length, 1/peak, energy


def field_index(gap, outer, inner, height, hole=4, extent=30, n=24):
    """Integral of squared normal field on a flat annulus, up to common factors.

    Sum uniformly charged magnet end faces of opposite sign in polar coordinates.
    Symmetry halves the angular interval. Common factors cancel in ratios.
    """
    dr = (outer-inner)/n
    cells = [(inner+(i+0.5)*dr, math.cos(math.pi*(j+0.5)/(2*n)))
             for i in range(n) for j in range(2*n)]
    total = 0
    step = (extent-hole)/(8*n)
    for i in range(8*n):
        r = hole+(i+0.5)*step
        field = 0
        for rho, cosine in cells:
            d2 = r*r + rho*rho - 2*r*rho*cosine
            field += rho * (gap/(gap**2+d2)**1.5 -
                            (gap+height)/((gap+height)**2+d2)**1.5)
        total += r*(field*dr*math.pi/n)**2*step
    return total


def pivot_data():
    lines = report_lines("pivot_study")
    free, = [ast.literal_eval(line.split(" = ")[1]) for line in lines if line.startswith("ECHO: free =")]
    paths = dict(ast.literal_eval(line.split(" = ")[1]) for line in lines if line.startswith("ECHO: spans ="))
    return free, paths


def pivot_report():
    free, paths = pivot_data()
    for name, index, target in zip(("X", "Y"), (0, 3), free):
        rows = {angle: bend([path[index]]) for angle, path in paths.items()}
        worst = min(rows, key=lambda angle: rows[angle][1])
        error = max(abs(row[0]-target) for row in rows.values())
        slope = max(abs(rows[a+1][2]-rows[a-1][2])/math.radians(2)
                    for a in sorted(rows)[1:-1])
        print(f"{name} arch {target} mm, max length error {error:.4f} mm, "
              f"min radius {rows[worst][1]:.3f} mm at {worst}°, peak |torque/EI| {slope:.3f} /mm")
    length, radius, _ = bend(paths[0][1:3])
    print(f"Ring span {length:.3f} mm, min radius {radius:.3f} mm")


def main():
    (diam, free, pull, tip, bowl, od, bore, h, lip), curves = geometry()
    data = {angle: bend(pair) for angle, pair in curves}
    print("Tilt (deg), smooth length (mm), minimum radius (mm), energy/EI (1/mm)")
    for angle, (length, radius, energy) in data.items():
        if angle % 5 == 0:
            print(f"{angle:3} {length:8.3f} {radius:8.3f} {energy:8.3f}")
    limit = 2*pull*math.sin(math.radians(5))
    slope = (data[6][2]-data[4][2])/math.radians(2)
    print(f"Minimum radius {min(row[1] for row in data.values()):.3f} mm for {diam} mm envelope")
    print(f"Max length error vs {free} mm: {max(abs(row[0]-free) for row in data.values()):.3f} mm")
    print(f"5° pull {limit:.4f} N mm, tangential force at exit {1000*limit/tip:.2f} mN")
    print(f"5° elastic torque/EI {-slope:.3f} /mm, positive increases tilt")
    print(f"EI using full 5° budget {limit/abs(slope):.4f} N mm²")
    pivot_report()
    args = od/2, bore/2, h
    reference = field_index(bowl-tip+lip, *args)
    print("Gap (mm), field index relative to nominal perforated plane")
    for gap in (4, 6, 8, bowl-tip+lip, 10):
        print(f"{gap:5.1f} {field_index(gap, *args)/reference:.3f}")
    print(f"Nominal perforated / solid: {reference/field_index(bowl-tip+lip, *args, hole=0):.3f}")


if __name__ == "__main__":
    main()
