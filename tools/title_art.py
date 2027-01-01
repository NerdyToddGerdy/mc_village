#!/usr/bin/env python3
"""Draws the title art on the loading screen, game/assets/art/title.png (the project's boot splash).

Our own drawing in the game's colours (view/palette.gd): a patch of forest in isometric blocks,
a house whose roof is still a chalk blueprint, and the name in the game's own font.

    python3 tools/title_art.py     # needs Playwright and its Chromium

The background is transparent: the boot splash's bg_color shows through. The bottom of the picture
is left empty, because the web page's progress bar and loading message sit there.
"""
import base64
import pathlib
import random

from playwright.sync_api import sync_playwright

ROOT = pathlib.Path(__file__).resolve().parent.parent
OUT = ROOT / "game/assets/art/title.png"
FONT = ROOT / "game/assets/fonts/BricolageGrotesque.ttf"

W = 30   # half a block's width on screen
H = 15   # half its top face's height
Z = 32   # a block's height
OX, OY = 480, 320

CHALK = "#ECEAE2"
GRASS, DIRT, LOG, LEAVES = "#6F8F4E", "#7B5E42", "#7A5634", "#4E7A3A"
PLANK, ROOF, COBBLE, SKIN, LEGS = "#C49A62", "#8E5E3C", "#8A8D86", "#D9A77C", "#3A3B45"
SHIRT = "#6FA8DC"

rng = random.Random(8)
parts = []


def at(x, y, z):
    """A point of the block grid on the picture."""
    return (OX + (x - y) * W, OY + (x + y) * H - z * Z)


def shade(colour, f):
    c = [int(colour[i:i + 2], 16) for i in (1, 3, 5)]
    return "#%02x%02x%02x" % tuple(max(0, min(255, round(v * f))) for v in c)


def poly(points, fill, stroke="none", width=0, extra=""):
    pts = " ".join("%.1f,%.1f" % p for p in points)
    parts.append(f'<polygon points="{pts}" fill="{fill}" stroke="{stroke}" stroke-width="{width}" stroke-linejoin="round" {extra}/>')


def face(origin, u, v, colour, speckle):
    """A face from a corner and its two edges, with a few square texels of lighter and darker colour."""
    def p(a, b):
        o = at(*origin)
        e = at(*[origin[i] + u[i] for i in range(3)])
        f = at(*[origin[i] + v[i] for i in range(3)])
        return (o[0] + (e[0] - o[0]) * a + (f[0] - o[0]) * b, o[1] + (e[1] - o[1]) * a + (f[1] - o[1]) * b)
    poly([p(0, 0), p(1, 0), p(1, 1), p(0, 1)], colour, shade(colour, 0.72), 1.2)
    for _ in range(speckle):
        a, b = rng.randrange(0, 4) / 4, rng.randrange(0, 4) / 4
        s = 0.25
        poly([p(a, b), p(a + s, b), p(a + s, b + s), p(a, b + s)], shade(colour, rng.choice((0.86, 1.13))))


def block(x, y, z, top, side=None, size=(1, 1, 1), speckle=3):
    side = side or top
    dx, dy, dz = size
    face((x, y + dy, z + dz), (dx, 0, 0), (0, 0, -dz), shade(side, 0.86), speckle)  # left
    face((x + dx, y, z + dz), (0, dy, 0), (0, 0, -dz), shade(side, 0.66), speckle)  # right
    face((x, y, z + dz), (dx, 0, 0), (0, dy, 0), top, speckle)


def chalk(points, dashed=False, width=2.4):
    d = "M " + " L ".join("%.1f %.1f" % at(*p) for p in points)
    dash = 'stroke-dasharray="9 7"' if dashed else ""
    parts.append(f'<path d="{d}" fill="none" stroke="{CHALK}" stroke-width="{width}" stroke-linecap="round" stroke-linejoin="round" {dash}/>')


def tree(x, y, tall):
    block(x + 0.3, y + 0.3, 1, LOG, size=(0.4, 0.4, tall), speckle=0)
    block(x - 0.25, y - 0.25, 1 + tall, LEAVES, size=(1.5, 1.5, 1), speckle=6)
    block(x + 0.1, y + 0.1, 2 + tall, LEAVES, size=(0.8, 0.8, 0.7), speckle=4)


# The ground: a 7 x 7 patch of grass over one course of earth.
N = 7
for s in range(2 * N - 1):
    for x in range(max(0, s - N + 1), min(N, s + 1)):
        y = s - x
        block(x, y, 0, GRASS if (x + y) % 3 else shade(GRASS, 1.05), DIRT, speckle=4)

# Back to front.
tree(0, 0, 1.6)
tree(3, 0, 1.0)
tree(0, 3, 0.9)
# The house: plank walls up, the roof still chalked in.
block(2, 2, 1, shade(LOG, 0.55), PLANK, size=(3, 2, 1.5), speckle=0)  # dark inside: it is open
for k in (0.5, 1.0):
    chalk_y = 1 + k
    for a, b in (((2, 4), (5, 4)), ((5, 4), (5, 2))):
        p, q = at(a[0], a[1], chalk_y), at(b[0], b[1], chalk_y)
        parts.append(f'<path d="M {p[0]} {p[1]} L {q[0]} {q[1]}" stroke="{shade(PLANK, 0.5)}" stroke-width="1.6"/>')
face((3.2, 4, 2.05), (0.7, 0, 0), (0, 0, -1.05), LOG, 0)       # door
face((5, 3.35, 2.05), (0, -0.65, 0), (0, 0, -0.55), "#3A3B45", 0)  # window
ridge_a, ridge_b = (2, 3, 3.75), (5, 3, 3.75)
chalk([(2, 4, 2.5), ridge_a, (2, 2, 2.5)], dashed=True)
chalk([(5, 4, 2.5), ridge_b, (5, 2, 2.5)], dashed=True)
chalk([ridge_a, ridge_b], dashed=True)
chalk([(2, 2, 2.5), (5, 2, 2.5), (5, 4, 2.5), (2, 4, 2.5), (2, 2, 2.5)], width=2)
# The first of the roof already laid.
poly([at(2, 4, 2.5), at(3.2, 4, 2.5), at(3.2, 3, 3.75), at(2, 3, 3.75)], ROOF, CHALK, 2)
tree(6, 1, 1.2)
# Cobble, a stump and the builder.
block(5.6, 4.4, 1, COBBLE, size=(0.7, 0.7, 0.55), speckle=4)
block(6.15, 5.0, 1, COBBLE, size=(0.5, 0.5, 0.4), speckle=2)
block(1.2, 5.4, 1, PLANK, LOG, size=(0.55, 0.55, 0.35), speckle=0)
block(3.62, 5.42, 1, LEGS, size=(0.36, 0.28, 0.35), speckle=0)
block(3.55, 5.4, 1.35, SHIRT, size=(0.5, 0.34, 0.5), speckle=0)
block(3.6, 5.38, 1.85, SKIN, size=(0.4, 0.38, 0.4), speckle=0)
block(3.6, 5.38, 2.25, LOG, size=(0.4, 0.38, 0.1), speckle=0)
# A chalk claim line round the ground, as the game marks land.
chalk([(-0.35, -0.35, 1), (7.35, -0.35, 1), (7.35, 7.35, 1), (-0.35, 7.35, 1), (-0.35, -0.35, 1)], dashed=True, width=2)

font = base64.b64encode(FONT.read_bytes()).decode()
svg = f"""<svg xmlns="http://www.w3.org/2000/svg" width="960" height="960" viewBox="0 0 960 960">
<style>
@font-face {{ font-family: 'B'; src: url(data:font/ttf;base64,{font}); font-weight: 200 800; font-stretch: 75% 100%; }}
text {{ font-family: 'B'; text-anchor: middle; }}
.name {{ font-size: 150px; font-weight: 800; font-stretch: 75%; fill: {CHALK}; }}
</style>
{''.join(parts)}
<text class="name" x="480" y="741" style="fill:{DIRT}">BLOCK VILLAGE</text>
<text class="name" x="480" y="733">BLOCK VILLAGE</text>
<path d="M 150 766 H 810 M 150 755 V 777 M 810 755 V 777" fill="none" stroke="{CHALK}" stroke-width="3" stroke-linecap="round"/>
<text x="480" y="812" font-size="27" fill="#B3B8AF">Made with Godot Engine</text>
</svg>"""

OUT.parent.mkdir(parents=True, exist_ok=True)
with sync_playwright() as p:
    browser = p.chromium.launch()
    page = browser.new_page(viewport={"width": 960, "height": 960})
    page.set_content(f"<style>html,body{{margin:0}}</style>{svg}")
    page.evaluate("document.fonts.ready")
    page.screenshot(path=str(OUT), omit_background=True)
    browser.close()
print(OUT, OUT.stat().st_size, "bytes")
