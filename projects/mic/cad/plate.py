"""Make the files for printing the level grip: python3 plate.py in cad/. Requires Manifold OpenSCAD.

Writes each part as an STL file, the way it sits on the printer's bed, and centred 3MF files
laid out for a 180 mm bed: m80-level-grip-plate.3mf (fork, cradle and saddle) plus the separate grip and coupon plates and
m80-dummy-mic-plate.3mf (a stand-in mic and its cap, for testing without an M80). The 3MF
files hold shapes only: the slicer still chooses the printer, the material and the supports.
"""

import math
from pathlib import Path
import struct
import subprocess
import zipfile

import check_fit

HERE = Path(__file__).parent
MODEL = HERE / "m80-level-grip.scad"
PLATE = HERE / "m80-level-grip-plate.3mf"
DUMMY_PLATE = HERE / "m80-dummy-mic-plate.3mf"
BED = 180  # mm, the smallest bed these have to fit
GAP = 10
# Where each part's corner goes on the bed, before the group is centred.
LAYOUT = {"fork": (0, 0), "cradle": (0, 86), "saddle": (80, 86)}
HANDLE = {"grip": (0, 0)}
COUPON = {"coupon": (0, 0)}
DUMMY = {"dummy": (0, 0), "dummy_cap": (58, 0)}


JOBS = [(PLATE, LAYOUT, "M80 level grip v1"),
        (HERE / "m80-handle-plate.3mf", HANDLE, "Handhold"),
        (HERE / "m80-grip-coupon.3mf", COUPON, "Interface samples"),
        (DUMMY_PLATE, DUMMY, "Stand-in for the M80, to fill with coins")]
PARTS = [part for _, layout, _ in JOBS for part in layout]


def stl_path(part, directory=HERE):
    name = part.replace("_", "-") if part in DUMMY else f"grip-{part}"
    return Path(directory) / f"m80-{name}.stl"


def export(part, directory=HERE):
    out = stl_path(part, directory)
    args = [check_fit.openscad(), "--backend=manifold", "--export-format", "binstl", "-o", str(out)]
    subprocess.run(args + ["-D", f'part="{part}"', str(MODEL)], check=True, capture_output=True)
    return out


def triangles(path):
    data = Path(path).read_bytes()
    (count,) = struct.unpack_from("<I", data, 80)
    for i in range(count):
        v = struct.unpack_from("<9f", data, 84 + 50 * i + 12)
        yield v[0:3], v[3:6], v[6:9]


def box(path):
    points = [p for t in triangles(path) for p in t]
    return [min(p[i] for p in points) for i in range(3)], [max(p[i] for p in points) for i in range(3)]


def flat_ceiling(path):
    """Area in mm2 of level faces that look down and are not on the bed: these need supports."""
    total = 0.0
    for a, b, c in triangles(path):
        u = [b[i] - a[i] for i in range(3)]
        v = [c[i] - a[i] for i in range(3)]
        n = [u[1] * v[2] - u[2] * v[1], u[2] * v[0] - u[0] * v[2], u[0] * v[1] - u[1] * v[0]]
        size = math.sqrt(sum(x * x for x in n))
        if size and n[2] / size < -0.9999 and max(a[2], b[2], c[2]) > 0.01:
            total += size / 2
    return total


def placed(directory=HERE, layout=LAYOUT):
    """Each part's offset on the bed, with the whole group centred."""
    boxes = {part: box(stl_path(part, directory)) for part in layout}
    corner = {part: (layout[part][0] - boxes[part][0][0], layout[part][1] - boxes[part][0][1]) for part in layout}
    far = [max(corner[part][i] + boxes[part][1][i] for part in layout) for i in range(2)]
    shift = [(BED - far[i]) / 2 for i in range(2)]
    return {part: (corner[part][0] + shift[0], corner[part][1] + shift[1]) for part in layout}, boxes


def centre_of_weight(path):
    """Where a solid print of this STL balances, in mm."""
    total = 0.0
    moment = [0.0, 0.0, 0.0]
    for a, b, c in triangles(path):
        six = (a[0] * (b[1] * c[2] - b[2] * c[1]) - a[1] * (b[0] * c[2] - b[2] * c[0])
               + a[2] * (b[0] * c[1] - b[1] * c[0]))
        total += six
        for i in range(3):
            moment[i] += six * (a[i] + b[i] + c[i]) / 4
    return [m / total for m in moment]


def write(directory=HERE, plate=PLATE, layout=LAYOUT, title="M80 level grip, version 1"):
    offsets, _ = placed(directory, layout)
    objects = []
    items = []
    for number, part in enumerate(layout, 1):
        index = {}
        faces = []
        for triangle in triangles(stl_path(part, directory)):
            faces.append([index.setdefault(point, len(index)) for point in triangle])
        dx, dy = offsets[part]
        vertices = "".join(f'<vertex x="{x + dx:.4f}" y="{y + dy:.4f}" z="{z:.4f}"/>' for x, y, z in index)
        faces = "".join(f'<triangle v1="{a}" v2="{b}" v3="{c}"/>' for a, b, c in faces if len({a, b, c}) == 3)
        objects.append(f'<object id="{number}" type="model" name="{part}"><mesh><vertices>{vertices}</vertices>'
                       f"<triangles>{faces}</triangles></mesh></object>")
        items.append(f'<item objectid="{number}"/>')
    model = ('<?xml version="1.0" encoding="UTF-8"?>\n<model unit="millimeter" xml:lang="en-US" '
             'xmlns="http://schemas.microsoft.com/3dmanufacturing/core/2015/02">'
             f'<metadata name="Title">{title}</metadata>'
             f'<resources>{"".join(objects)}</resources><build>{"".join(items)}</build></model>')
    files = {
        "[Content_Types].xml": '<?xml version="1.0" encoding="UTF-8"?>\n<Types '
        'xmlns="http://schemas.openxmlformats.org/package/2006/content-types"><Default Extension="rels" '
        'ContentType="application/vnd.openxmlformats-package.relationships+xml"/><Default Extension="model" '
        'ContentType="application/vnd.ms-package.3dmanufacturing-3dmodel+xml"/></Types>',
        "_rels/.rels": '<?xml version="1.0" encoding="UTF-8"?>\n<Relationships '
        'xmlns="http://schemas.openxmlformats.org/package/2006/relationships"><Relationship '
        'Target="/3D/3dmodel.model" Id="rel0" '
        'Type="http://schemas.microsoft.com/3dmanufacturing/2013/01/3dmodel"/></Relationships>',
        "3D/3dmodel.model": model,
    }
    with zipfile.ZipFile(plate, "w", zipfile.ZIP_DEFLATED) as archive:
        for name, text in files.items():
            # A fixed date, so making the file again gives the same bytes.
            archive.writestr(zipfile.ZipInfo(name, (2026, 1, 1, 0, 0, 0)), text, zipfile.ZIP_DEFLATED)
    return plate


if __name__ == "__main__":
    for part in PARTS:
        print(export(part).name)
    for path, layout, title in JOBS:
        print(write(plate=path, layout=layout, title=title).name)
