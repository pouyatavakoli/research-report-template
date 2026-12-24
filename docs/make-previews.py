"""Turn build/main.pdf into the images used by README.md. Run with `make previews`."""
import subprocess
import tempfile
from pathlib import Path

from PIL import Image, ImageDraw, ImageFilter

ROOT = Path(__file__).resolve().parent.parent
OUT = ROOT / "docs" / "previews"
# PDF page number -> image name
PAGES = {1: "title", 4: "contents", 7: "persian", 8: "components", 9: "english", 10: "references"}
HERO = ["title", "persian", "components", "english"]


def framed(page: Image.Image) -> Image.Image:
    """White page with a hairline border, so it stands out in light and dark mode."""
    ImageDraw.Draw(page).rectangle((0, 0, page.width - 1, page.height - 1), outline="#C9D3DE")
    return page


def main() -> None:
    OUT.mkdir(parents=True, exist_ok=True)
    images = {}
    with tempfile.TemporaryDirectory() as tmp:
        for number, name in PAGES.items():
            target = Path(tmp) / name
            subprocess.run(
                ["pdftoppm", "-r", "90", "-png", "-singlefile", "-f", str(number), "-l", str(number),
                 str(ROOT / "build" / "main.pdf"), str(target)], check=True)
            images[name] = framed(Image.open(f"{target}.png").convert("RGB"))
            images[name].save(OUT / f"{name}.png", optimize=True)

    width, gap, margin = 440, 36, 56
    pages = [images[n].resize((width, round(width * images[n].height / images[n].width)), Image.LANCZOS)
             for n in HERO]
    height = pages[0].height
    size = (2 * margin + len(pages) * width + (len(pages) - 1) * gap, height + 2 * margin)
    hero, shadow = Image.new("RGB", size, "#E9F0F7"), Image.new("L", size, 0)
    spots = [(margin + i * (width + gap), margin) for i in range(len(pages))]
    for x, y in spots:
        ImageDraw.Draw(shadow).rectangle((x, y + 8, x + width, y + height + 8), fill=70)
    hero.paste("#1F4E79", mask=shadow.filter(ImageFilter.GaussianBlur(12)))
    for page, spot in zip(pages, spots):
        hero.paste(page, spot)
    hero.save(OUT / "hero.png", optimize=True)


if __name__ == "__main__":
    main()
