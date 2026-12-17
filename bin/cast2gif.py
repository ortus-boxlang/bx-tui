#!/usr/bin/env python3
"""cast2gif: turn an asciicast v2 file into a small animated GIF or an MP4.

    python3 -I bin/cast2gif.py demo.cast demo.gif
    python3 -I bin/cast2gif.py demo.cast demo.gif --font-size 16 --max-idle 1.5 --colors 96
    python3 -I bin/cast2gif.py demo.cast demo.mp4          (H.264, yuv420p, faststart; needs ffmpeg)
    python3 -I bin/cast2gif.py --selftest

It has a small terminal emulator (SGR colours with 16, 256 and true colour, bold, dim, underline, reverse, cursor moves,
erase, scrolling) and draws the screen with Pillow and DejaVu Sans Mono. A frame is drawn only when the screen changed,
the time between frames is at least 100 ms (10 frames a second at most) and a pause longer than --max-idle becomes
--max-idle. The GIF has one shared palette, keeps only the parts that change between frames.

Needs Python 3 and Pillow. The font is looked for in the usual folders, or given with --font and --font-bold.
Box drawing and block characters are drawn as shapes, not from the font, so lines meet without gaps at any size.
Emoji are drawn from a color emoji font (Noto Color Emoji or Apple Color Emoji) when one is installed.
"""
import argparse
import json
import os
import sys
import unicodedata

DEFAULT_FG = (208, 208, 208)
DEFAULT_BG = (20, 22, 26)

# the 16 colours of the terminal (a muted dark scheme)
ANSI16 = [
    (30, 30, 36), (205, 75, 75), (95, 175, 95), (215, 175, 70),
    (80, 140, 220), (180, 110, 200), (70, 180, 190), (205, 205, 205),
    (100, 100, 110), (240, 110, 110), (130, 220, 130), (250, 215, 110),
    (120, 175, 250), (215, 150, 235), (110, 220, 225), (255, 255, 255),
]

FONT_DIRS = [
    "/usr/share/fonts/truetype/dejavu", "/usr/share/fonts/dejavu", "/usr/share/fonts/TTF",
    "/Library/Fonts", "/System/Library/Fonts/Supplemental", "C:/Windows/Fonts",
]


def color256(n):
    """The RGB of an entry of the 256 colour palette."""
    if n < 16:
        return ANSI16[n]
    if n < 232:
        n -= 16
        steps = [0, 95, 135, 175, 215, 255]
        return (steps[n // 36], steps[(n // 6) % 6], steps[n % 6])
    level = 8 + (n - 232) * 10
    return (level, level, level)


def width_of(ch):
    """Columns a character takes: 2 for wide characters, 0 for combining marks, otherwise 1."""
    if ch < " ":
        return 0
    if unicodedata.combining(ch):
        return 0
    return 2 if unicodedata.east_asian_width(ch) in ("W", "F") else 1


class Screen:
    """A terminal screen of cols by rows cells. A cell is (character, foreground, background, flags)."""

    def __init__(self, cols, rows):
        self.cols, self.rows = cols, rows
        self.blank = (" ", None, None, 0)
        self.cells = [[self.blank] * cols for _ in range(rows)]
        self.x = self.y = 0
        self.pen = [None, None, 0]  # foreground, background, flags (1 bold, 2 dim, 4 underline, 8 reverse, 16 italic)
        self.state = "text"
        self.buf = ""

    # -- output ------------------------------------------------------------------------------------------------

    def feed(self, text):
        for ch in text:
            self.step(ch)

    def step(self, ch):
        if self.state == "text":
            if ch == "\x1b":
                self.state, self.buf = "esc", ""
            elif ch == "\n":
                self.newline()
            elif ch == "\r":
                self.x = 0
            elif ch == "\b":
                self.x = max(0, self.x - 1)
            elif ch == "\t":
                self.x = min(self.cols - 1, (self.x // 8 + 1) * 8)
            elif ch >= " " and ch != "\x7f":
                self.put(ch)
        elif self.state == "esc":
            if ch == "[":
                self.state, self.buf = "csi", ""
            elif ch == "]":
                self.state, self.buf = "osc", ""
            elif ch in "()":
                self.state = "skip1"
            else:
                self.state = "text"
        elif self.state == "skip1":
            self.state = "text"
        elif self.state == "osc":
            if ch == "\x07":
                self.state = "text"
            elif ch == "\x1b":
                self.state = "oscesc"
        elif self.state == "oscesc":
            self.state = "text"
        elif self.state == "csi":
            if "\x40" <= ch <= "\x7e":
                self.csi(self.buf, ch)
                self.state = "text"
            else:
                self.buf += ch

    def put(self, ch):
        width = width_of(ch)
        if width == 0:
            return
        if self.x + width > self.cols:
            self.newline()
            self.x = 0
        fg, bg, flags = self.pen
        self.cells[self.y][self.x] = (ch, fg, bg, flags)
        if width == 2 and self.x + 1 < self.cols:
            self.cells[self.y][self.x + 1] = ("", fg, bg, flags)
        self.x += width

    def newline(self):
        if self.y == self.rows - 1:
            self.cells.pop(0)
            self.cells.append([self.blank] * self.cols)
        else:
            self.y += 1

    def numbers(self, params, default):
        out = []
        for part in params.replace(":", ";").split(";"):
            out.append(int(part) if part.isdigit() else default)
        return out or [default]

    def csi(self, params, final):
        private = params[:1] in ("?", ">", "=", "<")
        if private:
            return  # modes such as hide cursor change nothing we draw
        nums = self.numbers(params, 0)
        first = nums[0]
        one = first if first > 0 else 1
        if final == "m":
            self.sgr(nums if params else [0])
        elif final in "Hf":
            row = one
            col = nums[1] if len(nums) > 1 and nums[1] > 0 else 1
            self.y = min(self.rows - 1, row - 1)
            self.x = min(self.cols - 1, col - 1)
        elif final == "A":
            self.y = max(0, self.y - one)
        elif final == "B":
            self.y = min(self.rows - 1, self.y + one)
        elif final == "C":
            self.x = min(self.cols - 1, self.x + one)
        elif final == "D":
            self.x = max(0, self.x - one)
        elif final == "G":
            self.x = min(self.cols - 1, one - 1)
        elif final == "d":
            self.y = min(self.rows - 1, one - 1)
        elif final == "J":
            if first == 0:
                self.erase_row(self.y, self.x, self.cols)
                for y in range(self.y + 1, self.rows):
                    self.erase_row(y, 0, self.cols)
            elif first == 1:
                for y in range(0, self.y):
                    self.erase_row(y, 0, self.cols)
                self.erase_row(self.y, 0, self.x + 1)
            else:
                for y in range(self.rows):
                    self.erase_row(y, 0, self.cols)
        elif final == "K":
            if first == 0:
                self.erase_row(self.y, self.x, self.cols)
            elif first == 1:
                self.erase_row(self.y, 0, self.x + 1)
            else:
                self.erase_row(self.y, 0, self.cols)
        elif final == "X":
            self.erase_row(self.y, self.x, self.x + one)
        elif final == "P":
            row = self.cells[self.y]
            del row[self.x:self.x + one]
            row.extend([self.blank] * (self.cols - len(row)))
        elif final == "@":
            row = self.cells[self.y]
            row[self.x:self.x] = [self.blank] * one
            del row[self.cols:]
        elif final == "S":
            for _ in range(one):
                self.cells.pop(0)
                self.cells.append([self.blank] * self.cols)
        elif final == "T":
            for _ in range(one):
                self.cells.pop()
                self.cells.insert(0, [self.blank] * self.cols)

    def erase_row(self, y, start, end):
        blank = (" ", None, self.pen[1], 0)
        for x in range(max(0, start), min(self.cols, end)):
            self.cells[y][x] = blank

    def sgr(self, nums):
        i = 0
        while i < len(nums):
            n = nums[i]
            if n == 0:
                self.pen = [None, None, 0]
            elif n == 1:
                self.pen[2] |= 1
            elif n == 2:
                self.pen[2] |= 2
            elif n == 3:
                self.pen[2] |= 16
            elif n == 4:
                self.pen[2] |= 4
            elif n == 7:
                self.pen[2] |= 8
            elif n == 22:
                self.pen[2] &= ~3
            elif n == 23:
                self.pen[2] &= ~16
            elif n == 24:
                self.pen[2] &= ~4
            elif n == 27:
                self.pen[2] &= ~8
            elif 30 <= n <= 37:
                self.pen[0] = ANSI16[n - 30]
            elif 90 <= n <= 97:
                self.pen[0] = ANSI16[n - 90 + 8]
            elif 40 <= n <= 47:
                self.pen[1] = ANSI16[n - 40]
            elif 100 <= n <= 107:
                self.pen[1] = ANSI16[n - 100 + 8]
            elif n == 39:
                self.pen[0] = None
            elif n == 49:
                self.pen[1] = None
            elif n in (38, 48):
                slot = 0 if n == 38 else 1
                if i + 2 < len(nums) and nums[i + 1] == 5:
                    self.pen[slot] = color256(min(255, nums[i + 2]))
                    i += 2
                elif i + 4 < len(nums) and nums[i + 1] == 2:
                    self.pen[slot] = tuple(min(255, v) for v in nums[i + 2:i + 5])
                    i += 4
            i += 1

    def snapshot(self):
        """The screen as a hashable value."""
        return tuple(tuple(row) for row in self.cells)


# -- cast ---------------------------------------------------------------------------------------------------------


def read_cast(path):
    """Reads a cast: the header struct and a list of (seconds, text) output events."""
    with open(path, encoding="utf-8") as handle:
        lines = [line for line in handle.read().split("\n") if line.strip()]
    header = json.loads(lines[0])
    if header.get("version") != 2:
        raise SystemExit("%s is not an asciicast v2 file" % path)
    events = []
    for line in lines[1:]:
        time, kind, data = json.loads(line)
        if kind == "o":
            events.append((float(time), data))
    return header, events


def screens(header, events):
    """Plays the events and gives [(seconds, snapshot)] with one entry for each time the screen changed."""
    screen = Screen(header["width"], header["height"])
    out = []
    last = None
    for time, data in events:
        screen.feed(data)
        snap = screen.snapshot()
        if snap != last:
            out.append((time, snap))
            last = snap
    return out


def timeline(shots, max_idle=1.5, min_step=0.1):
    """From [(seconds, snapshot)] to [(snapshot, seconds on screen)]: 10 frames a second at most, long pauses cut down."""
    frames = []
    for time, snap in shots:
        slot = round(time / min_step)
        if frames and frames[-1][0] == slot:
            frames[-1] = (slot, snap)
        else:
            frames.append((slot, snap))
    out = []
    for n, (slot, snap) in enumerate(frames):
        if n + 1 < len(frames):
            span = (frames[n + 1][0] - slot) * min_step
        else:
            span = max_idle
        span = max(min_step, min(max_idle, span))
        if out and out[-1][0] == snap:
            out[-1] = (snap, out[-1][1] + span)
        else:
            out.append((snap, span))
    return out


# -- drawing ------------------------------------------------------------------------------------------------------


EMOJI_FONTS = [
    "/usr/share/fonts/truetype/noto/NotoColorEmoji.ttf", "/usr/share/fonts/noto/NotoColorEmoji.ttf",
    "/usr/share/fonts/google-noto-emoji/NotoColorEmoji.ttf", "/System/Library/Fonts/Apple Color Emoji.ttc",
]


def is_emoji(symbol):
    """Whether a symbol is an emoji: a code point from U+1F000 up, or any symbol in emoji presentation (U+FE0F)."""
    return any(ord(c) >= 0x1F000 for c in symbol) or "\ufe0f" in symbol


def find_emoji_font():
    """A color emoji font, or None. Color bitmap fonts only open at the sizes they hold, so a few are tried."""
    from PIL import ImageFont
    for path in EMOJI_FONTS:
        if not os.path.exists(path):
            continue
        for size in (109, 160, 96, 64, 48):
            try:
                return ImageFont.truetype(path, size)
            except OSError:
                continue
    return None


def find_font(name, given):
    if given:
        return given
    for folder in FONT_DIRS:
        path = os.path.join(folder, name)
        if os.path.exists(path):
            return path
    raise SystemExit("font %s not found; pass --font and --font-bold" % name)


def _box_table():
    """The strokes of box drawing characters: (left, right, up, down), 0 none, 1 light, 2 heavy, 3 double."""
    t = {}
    def add(ch, left, right, up, down):
        t[ch] = (left, right, up, down)
    for ch, spec in zip("─━│┃", [(1, 1, 0, 0), (2, 2, 0, 0), (0, 0, 1, 1), (0, 0, 2, 2)]):
        add(ch, *spec)
    for ch, spec in zip("┌┐└┘", [(0, 1, 0, 1), (1, 0, 0, 1), (0, 1, 1, 0), (1, 0, 1, 0)]):
        add(ch, *spec)
    for ch, spec in zip("┏┓┗┛", [(0, 2, 0, 2), (2, 0, 0, 2), (0, 2, 2, 0), (2, 0, 2, 0)]):
        add(ch, *spec)
    for ch, spec in zip("╭╮╰╯", [(0, 1, 0, 1), (1, 0, 0, 1), (0, 1, 1, 0), (1, 0, 1, 0)]):
        add(ch, *spec)
    for ch, spec in zip("├┤┬┴┼", [(0, 1, 1, 1), (1, 0, 1, 1), (1, 1, 0, 1), (1, 1, 1, 0), (1, 1, 1, 1)]):
        add(ch, *spec)
    for ch, spec in zip("┣┫┳┻╋", [(0, 2, 2, 2), (2, 0, 2, 2), (2, 2, 0, 2), (2, 2, 2, 0), (2, 2, 2, 2)]):
        add(ch, *spec)
    for ch, spec in zip("═║", [(3, 3, 0, 0), (0, 0, 3, 3)]):
        add(ch, *spec)
    for ch, spec in zip("╔╗╚╝", [(0, 3, 0, 3), (3, 0, 0, 3), (0, 3, 3, 0), (3, 0, 3, 0)]):
        add(ch, *spec)
    for ch, spec in zip("╠╣╦╩╬", [(0, 3, 3, 3), (3, 0, 3, 3), (3, 3, 0, 3), (3, 3, 3, 0), (3, 3, 3, 3)]):
        add(ch, *spec)
    return t


BOX = _box_table()
BLOCKS = {
    "█": (0, 0, 1, 1), "▀": (0, 0, 1, 0.5), "▄": (0, 0.5, 1, 1), "▌": (0, 0, 0.5, 1), "▐": (0.5, 0, 1, 1),
}
LEVELS = "▁▂▃▄▅▆▇█"
SHADES = {"░": 0.25, "▒": 0.5, "▓": 0.75}


class Painter:
    """Draws screens as pictures. The cell box is a whole number of pixels so box lines meet exactly."""

    def __init__(self, cols, rows, size, font_path, bold_path):
        from PIL import Image, ImageDraw, ImageFont
        self.Image, self.ImageDraw = Image, ImageDraw
        self.cols, self.rows = cols, rows
        probe = ImageFont.truetype(font_path, 100)
        advance = probe.getlength("M") / 100.0
        # pick the font size that makes the advance a whole number of pixels
        self.cw = max(5, round(size * advance))
        fsize = self.cw / advance
        self.font = ImageFont.truetype(font_path, fsize)
        self.bold = ImageFont.truetype(bold_path, fsize)
        ascent, descent = self.font.getmetrics()
        self.ch = int((ascent + descent) * 1.08)
        self.base = ascent + (self.ch - ascent - descent) // 2
        self.width, self.height = cols * self.cw, rows * self.ch
        self.cache = {}
        # emoji are drawn from a color emoji font when there is one, scaled into their two cells
        self.emoji_font = find_emoji_font()
        self.emoji_cache = {}

    def emoji(self, symbol):
        """A picture of an emoji that fits two cells, with its alpha channel, or None when the font has no such glyph."""
        hit = self.emoji_cache.get(symbol, False)
        if hit is not False:
            return hit
        picture = None
        if self.emoji_font is not None:
            canvas = self.Image.new("RGBA", (256, 256), (0, 0, 0, 0))
            try:
                self.ImageDraw.Draw(canvas).text((16, 16), symbol, font=self.emoji_font, embedded_color=True)
            except (OSError, ValueError):
                canvas = None
            box = canvas.getbbox() if canvas is not None else None
            if box:
                glyph = canvas.crop(box)
                room_w, room_h = 2 * self.cw - 2, self.ch - 2
                ratio = min(room_w / glyph.width, room_h / glyph.height)
                picture = glyph.resize((max(1, int(glyph.width * ratio)), max(1, int(glyph.height * ratio))), self.Image.LANCZOS)
        self.emoji_cache[symbol] = picture
        return picture

    def row_image(self, row):
        key = tuple(row)
        hit = self.cache.get(key)
        if hit is not None:
            return hit
        img = self.Image.new("RGB", (self.width, self.ch), DEFAULT_BG)
        draw = self.ImageDraw.Draw(img)
        later = []
        for x, (symbol, fg, bg, flags) in enumerate(row):
            fg = fg or DEFAULT_FG
            bg = bg or DEFAULT_BG
            if flags & 8:
                fg, bg = bg, fg
            if flags & 2:
                fg = tuple((a + b) // 2 for a, b in zip(fg, bg))
            left = x * self.cw
            if bg != DEFAULT_BG:
                draw.rectangle([left, 0, left + self.cw - 1, self.ch - 1], fill=bg)
            if symbol and symbol != " ":
                picture = self.emoji(symbol) if is_emoji(symbol) else None
                if picture is not None:
                    # pasted once the row is drawn, so the background of the right half does not cover it
                    later.append((picture, left))
                else:
                    self.glyph(draw, symbol, left, fg, bg, flags)
            if flags & 4:
                y = self.base + 2
                draw.line([left, y, left + self.cw - 1, y], fill=fg)
        for picture, left in later:
            img.paste(picture, (left + (2 * self.cw - picture.width) // 2, (self.ch - picture.height) // 2), picture)
        if len(self.cache) > 4000:
            self.cache.clear()
        self.cache[key] = img
        return img

    def glyph(self, draw, symbol, left, fg, bg, flags):
        cw, ch = self.cw, self.ch
        if symbol in BOX:
            self.box(draw, BOX[symbol], left, fg, symbol in "╭╮╰╯")
        elif symbol in BLOCKS:
            x0, y0, x1, y1 = BLOCKS[symbol]
            draw.rectangle([left + int(x0 * cw), int(y0 * ch), left + round(x1 * cw) - 1, round(y1 * ch) - 1], fill=fg)
        elif symbol in LEVELS:
            height = (LEVELS.index(symbol) + 1) / 8.0
            draw.rectangle([left, ch - max(1, round(height * ch)), left + cw - 1, ch - 1], fill=fg)
        elif symbol in SHADES:
            mix = SHADES[symbol]
            shade = tuple(int(b + (f - b) * mix) for f, b in zip(fg, bg))
            draw.rectangle([left, 0, left + cw - 1, ch - 1], fill=shade)
        else:
            font = self.bold if flags & 1 else self.font
            draw.text((left, self.base), symbol, font=font, fill=fg, anchor="ls")

    def box(self, draw, strokes, left, fg, rounded):
        cw, ch = self.cw, self.ch
        cx, cy = left + cw // 2, ch // 2
        for side, kind in zip(("l", "r", "u", "d"), strokes):
            if kind == 0:
                continue
            thick = 2 if kind == 2 else 1
            offsets = [0] if kind != 3 else [-1, 1]
            for off in offsets:
                if side == "l":
                    draw.rectangle([left, cy + off, cx, cy + off + thick - 1], fill=fg)
                elif side == "r":
                    draw.rectangle([cx, cy + off, left + cw - 1, cy + off + thick - 1], fill=fg)
                elif side == "u":
                    draw.rectangle([cx + off, 0, cx + off + thick - 1, cy], fill=fg)
                else:
                    draw.rectangle([cx + off, cy, cx + off + thick - 1, ch - 1], fill=fg)

    def paint(self, snap):
        img = self.Image.new("RGB", (self.width, self.height), DEFAULT_BG)
        for y, row in enumerate(snap):
            img.paste(self.row_image(row), (0, y * self.ch))
        return img


def make_gif(cast_path, gif_path, size=16, max_idle=1.5, colors=64, scale=1.0, font=None, bold=None, quiet=False):
    from PIL import Image
    header, events = read_cast(cast_path)
    shots = screens(header, events)
    frames = timeline(shots, max_idle)
    font_path = find_font("DejaVuSansMono.ttf", font)
    bold_path = find_font("DejaVuSansMono-Bold.ttf", bold)
    painter = Painter(header["width"], header["height"], size, font_path, bold_path)
    images = [painter.paint(snap) for snap, _ in frames]
    durations = [int(round(span * 1000 / 10.0)) * 10 for _, span in frames]
    if scale != 1.0:
        images = [im.resize((int(im.width * scale), int(im.height * scale)), Image.LANCZOS) for im in images]
    # one palette for the whole animation, made from a sample of the frames
    step = max(1, len(images) // 24)
    sample = images[::step]
    sheet = Image.new("RGB", (images[0].width, images[0].height * len(sample)))
    for n, im in enumerate(sample):
        sheet.paste(im, (0, n * images[0].height))
    palette = sheet.quantize(colors=colors, method=Image.MEDIANCUT, dither=Image.NONE)
    quant = [im.quantize(palette=palette, dither=Image.NONE) for im in images]
    quant[0].save(
        gif_path, save_all=True, append_images=quant[1:], duration=durations, loop=0, optimize=True, disposal=1,
    )
    if not quiet:
        print("%s: %d frames, %d ms, %dx%d, %d bytes" % (
            gif_path, len(quant), sum(durations), quant[0].width, quant[0].height, os.path.getsize(gif_path)))
    return len(quant)


def make_mp4(cast_path, mp4_path, size=16, max_idle=1.5, scale=1.0, crf=24, font=None, bold=None, quiet=False):
    """Renders the cast like make_gif but into an H.264 MP4 (yuv420p, even size, faststart) at a constant 10 frames a second.

    The pictures are piped to ffmpeg as PNG, each one repeated for as many tenths of a second as it stays on the screen, so
    no frame files are written. Needs ffmpeg on the PATH."""
    import io
    import shutil
    import subprocess
    from PIL import Image
    ffmpeg = shutil.which("ffmpeg")
    if not ffmpeg:
        raise SystemExit("ffmpeg is needed for MP4 output and was not found on the PATH")
    header, events = read_cast(cast_path)
    frames = timeline(screens(header, events), max_idle)
    painter = Painter(header["width"], header["height"], size, find_font("DejaVuSansMono.ttf", font), find_font("DejaVuSansMono-Bold.ttf", bold))
    width, height = int(painter.width * scale), int(painter.height * scale)
    command = [
        ffmpeg, "-y", "-loglevel", "error", "-f", "image2pipe", "-framerate", "10", "-i", "-",
        "-vf", "scale=%d:%d:flags=lanczos,pad=ceil(iw/2)*2:ceil(ih/2)*2:color=#%02x%02x%02x,format=yuv420p" % ((width, height) + DEFAULT_BG),
        "-c:v", "libx264", "-preset", "slow", "-crf", str(crf), "-pix_fmt", "yuv420p", "-movflags", "+faststart", "-r", "10", mp4_path,
    ]
    proc = subprocess.Popen(command, stdin=subprocess.PIPE)
    total = 0
    try:
        for snap, span in frames:
            buf = io.BytesIO()
            painter.paint(snap).save(buf, "PNG")
            data = buf.getvalue()
            count = max(1, int(round(span * 10)))
            total += count
            for _ in range(count):
                proc.stdin.write(data)
        proc.stdin.close()
    except BrokenPipeError:
        pass
    if proc.wait() != 0:
        raise SystemExit("ffmpeg failed")
    if not quiet:
        print("%s: %d frames, %.1f s, %d bytes" % (mp4_path, total, total / 10.0, os.path.getsize(mp4_path)))
    return total


# -- self test ---------------------------------------------------------------------------------------------------


def selftest():
    """Checks the emulator, the timeline and a tiny GIF. Exit code 0 when all pass."""
    import tempfile
    esc = "\x1b"
    s = Screen(10, 3)
    s.feed(esc + "[2J" + esc + "[2;3H" + esc + "[1;31mHi" + esc + "[0m" + esc + "[38;2;1;2;3mX" + esc + "[48;5;21mY")
    assert s.cells[1][2][0] == "H" and s.cells[1][2][1] == ANSI16[1] and s.cells[1][2][3] & 1, "sgr"
    assert s.cells[1][4][1] == (1, 2, 3), "truecolor"
    assert s.cells[1][5][2] == (0, 0, 255), "256 colour"
    s.feed(esc + "[1;1H" + esc + "[K" + "ab" + esc + "[1K")
    assert s.cells[0][0][0] == " " and s.cells[0][1][0] == " ", "erase"
    s.feed(esc + "[3;1Hz\r\nq")
    assert s.cells[2][0][0] == "q", "scroll"
    shots = [(0.0, "a"), (0.02, "b"), (5.0, "c")]
    line = timeline(shots, 1.5)
    assert [f[0] for f in line] == ["b", "c"] and abs(line[0][1] - 1.5) < 1e-9, "timeline %r" % (line,)
    folder = tempfile.mkdtemp(prefix="cast2gif-")
    cast = os.path.join(folder, "t.cast")
    gif = os.path.join(folder, "t.gif")
    with open(cast, "w", encoding="utf-8") as handle:
        handle.write('{"version":2,"width":20,"height":4}\n')
        handle.write(json.dumps([0.0, "o", esc + "[2J" + esc + "[1;1H" + esc + "[32m┌──┐" + esc + "[0m"]) + "\n")
        handle.write(json.dumps([0.5, "o", esc + "[2;1H│hi│" + esc + "[3;1H└──┘"]) + "\n")
    make_gif(cast, gif, quiet=True)
    with open(gif, "rb") as handle:
        assert handle.read(6) == b"GIF89a", "gif header"
    import shutil
    if shutil.which("ffmpeg"):
        mp4 = os.path.join(folder, "t.mp4")
        make_mp4(cast, mp4, quiet=True)
        with open(mp4, "rb") as handle:
            assert handle.read(8)[4:] == b"ftyp", "mp4 header"
        os.remove(mp4)
    os.remove(cast)
    os.remove(gif)
    os.rmdir(folder)
    print("cast2gif selftest ok")


def main(argv):
    parser = argparse.ArgumentParser(description="Turn an asciicast v2 file into an animated GIF.")
    parser.add_argument("cast", nargs="?")
    parser.add_argument("gif", nargs="?", help="the output: a .gif, or a .mp4 (H.264, needs ffmpeg)")
    parser.add_argument("--font-size", type=float, default=16, help="font size in pixels; the cell width is rounded to whole pixels (default 16 gives 10 by 20)")
    parser.add_argument("--max-idle", type=float, default=1.5, help="longest time one screen stays, in seconds")
    parser.add_argument("--colors", type=int, default=64, help="colours in the palette")
    parser.add_argument("--scale", type=float, default=1.0, help="scale the pictures, for example 0.8")
    parser.add_argument("--crf", type=int, default=24, help="quality of an MP4 output, lower is better (default 24)")
    parser.add_argument("--font")
    parser.add_argument("--font-bold")
    parser.add_argument("--selftest", action="store_true")
    args = parser.parse_args(argv)
    if args.selftest:
        selftest()
        return 0
    if not args.cast or not args.gif:
        parser.error("give a cast and a gif")
    if args.gif.lower().endswith(".mp4"):
        make_mp4(args.cast, args.gif, args.font_size, args.max_idle, args.scale, args.crf, args.font, args.font_bold)
    else:
        make_gif(args.cast, args.gif, args.font_size, args.max_idle, args.colors, args.scale, args.font, args.font_bold)
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
