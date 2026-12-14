---
title: The replay gallery
order: 19
summary: How the recordings on the gallery page and the home page are declared, played and recorded again.
---

# The replay gallery

The [gallery](../gallery.md) replays recordings of the example apps. The [bxtop page](../bxtop.md) plays the video of the bxtop recording. Nothing on the site runs a program: a recording is an [asciicast v2](https://docs.asciinema.org/manual/asciicast/v2/) file in `docs/assets/recordings`, and a small player draws its output in an [xterm.js](https://xtermjs.org/) terminal.

## Parts

| Path | Purpose |
|---|---|
| `docs/data/recordings.yaml` | The list of recordings. The one place to edit |
| `docs/assets/recordings/NAME.cast` | The recording. Made by `bin/record-examples.sh` |
| `docs/.overrides/bootstrap/includes/gallery-body.bxm` | Body of the gallery page: the entry `bxtop` as the featured player, then one card for every other entry, with a filter by `category` |
| `docs/.overrides/bootstrap/includes/*-body.bxm`, `shell.bxm` | The wide pages (home, tour, bxtop, gallery), in a shell without the docs tree |
| `docs/.overrides/bootstrap/slots/` | The header and the footer of every page |
| `docs/.overrides/bootstrap/includes/sprite.bxm` | The Phosphor icons of the site, as an inline sprite |
| `docs/.overrides/bootstrap/includes/replay-helpers.bxm` | `renderReplay()`, the markup of one player, used by both templates |
| `docs/assets/js/bxtui-replay.js` | The player |
| `docs/assets/css/bxtui-site.css` | Styles of the site and the player |

The theme comes from BxSites (`bootstrap`). Files under `docs/.overrides/bootstrap` replace or add to the files of the theme, and `bxsites.yaml` loads the stylesheet and the script (`extraCss` and `extraJs`).

## Add a recording

1. Write the tour of the example: `examples/NAME/tour.txt` (see [The recorder tool](../reference/bxtui-record.md#recording-the-examples)), and add the name to the list in `bin/record-examples.sh`.
2. Record it: `bin/record-examples.sh NAME`. This writes `docs/assets/recordings/NAME.cast`, and the GIF and MP4.
3. Add an entry to `docs/data/recordings.yaml`:

```yaml
- id: counter
  title: Counter
  description: The smallest app that uses the whole model.
  category: interactive
  cast: counter.cast
  source: examples/counter
  tags: [ store, actions, keymap ]
  cols: 72
  rows: 22
  poster: 0.6
```

| Key | Meaning |
|---|---|
| `id` | Unique. Used for the link `/gallery/#id` |
| `title`, `description` | Text of the card |
| `cast` | File name under `docs/assets/recordings` |
| `source` | Folder of the example, linked to GitHub |
| `category` | `dashboards`, `forms` or `interactive`. The gallery filter uses it |
| `tags` | Short labels |
| `cols`, `rows` | The size in the header of the cast (`width` and `height`). They reserve the space before the file is loaded, so the page does not move |
| `poster` | 0 to 1. The point of the recording that is shown while it is paused. Default 0.5 |
| `idle` | Seconds. The longest pause that is played. Default: `idle_time_limit` of the cast, else 1.5 |

The order of the file is the order of the cards. Build the site to check it (see below).

## Record again

```bash
bin/record-examples.sh bxtop            # one example
bin/record-examples.sh all              # all of them
bin/record-examples.sh gif bxtop        # only the GIF of an existing cast
```

The script needs the module in `build/module`, `boxlang` on the path, `python3` with Pillow for the GIFs and `ffmpeg` for the MP4s. The casts are deterministic, so a changed cast in git means the example changed. Commit the cast with the change that caused it.

## Use a player in another page

`renderReplay( rec, autoplay, loop, solo )` in `replay-helpers.bxm` returns the markup. In a template of the theme:

```text
<bx:include template="includes/replay-helpers.bxm">
<bx:output>#renderReplay( replayById( "chat" ), false, false, false )#</bx:output>
```

The player can also be written by hand. Any element with the `data-replay` attribute becomes a player:

```html
<figure class="replay" data-replay data-cast="/assets/recordings/chat.cast" data-cols="80" data-rows="24" data-title="chat">
  <div class="replay__frame" style="--replay-ar: 6960 / 4560"></div>
  <div class="replay__bar"></div>
</figure>
```

| Attribute | Meaning |
|---|---|
| `data-cast` | URL of the cast file |
| `data-cols`, `data-rows` | Size, used before the file is loaded |
| `data-title` | Name for the screen reader label |
| `data-autoplay` | Start when the player is on screen. Ignored with reduced motion |
| `data-loop` | Play again at the end |
| `data-poster` | 0 to 1, the still frame |
| `data-idle` | Longest pause in seconds |
| `data-speed` | Start speed, one of 0.5, 1, 2, 4 |

`--replay-ar` is the aspect ratio of the frame: `cols * 84 + 240` over `rows * 180 + 240`, which is the terminal at 8.4 by 18 pixels a cell plus 12 pixels of margin on every side, times ten. It only has to be close.

## How the player behaves

- It loads xterm.js (5.5.0, from jsdelivr with integrity hashes) and the cast only when the player comes within 400 pixels of the screen.
- It keeps the recorded columns and rows and scales the terminal with a CSS transform to the width of the frame, so a phone shows the same screen as a desktop. The fit addon of xterm.js would change the columns and break the layout of the app, so it is not used.
- A pause longer than the idle limit is played as the limit.
- With `prefers-reduced-motion: reduce` nothing starts by itself. A player that autoplays pauses when it is off screen or the tab is hidden.
- The controls are buttons, a range input and a select. With focus on the player: space or K plays and pauses, the arrow keys seek by five seconds, R restarts.

## Site structure, header and footer

The left menu is built by BxSites from the folders of `docs/`. A folder is a group, its `index.md` is the head of the group, and `order` sorts the pages. The groups, in order:

| Group | Folder | Holds |
|---|---|---|
| Home, Getting started, Gallery, CommandBox | top level | Single pages |
| Guides | `docs/guides` | How each part works, in reading order |
| Reference | `docs/reference` | Lookup pages: controls, polyfill controls, themes, events and keys, configuration, `bxtui-record`, version files |
| Project | `docs/project` | The design and the extensions |
| Help | `docs/help` | FAQ, troubleshooting, getting help, contributing, release notes |
| API | `docs/api` | `index.md` is committed. `docs/api/docbox` is generated by `bxSites docbox` and git-ignored |

A new page goes in the folder that fits, and a page of `guides`, `reference`, `help` or `project` must be linked from the `index.md` of its folder (`DocsSpec` checks it). Milestone plans and other internal notes do not belong in `docs/`.

Every group is closed until the page you are on is inside it: `theme.options.navExpandAll: false` in `bxsites.yaml`. Only the branch of the current page opens, so the API, with a group for each package, never opens by itself.

The header and the footer are the `header` and `footer` slots of the theme, overridden in `docs/.overrides/bootstrap/slots`. `layout.bxm` of the theme (pages with the menu) and `shell.bxm` (home and gallery) both render them, so they are on every page. The header has the skip link, the logo, the primary links (Docs, Gallery, Guides, Reference, API, Help, GitHub), the search, the theme toggle and a menu of the BoxLang ecosystem. Below 992 pixels the links fold into a menu button. The footer has the brand and social links, four link columns (Learn, Reference, Project, Community) and the bottom bar. The links are lists at the top of each slot file. The styles are in `bxtui-site.css` and the small script (skip target, closing the ecosystem menu) is `docs/assets/js/bxtui-site.js`.

## Build the site

The site is built by [BxSites](https://github.com/ortus-boxlang/bx-sites) from `docs/`:

```bash
boxlang bxSites docbox       # the API reference, optional
boxlang bxSites build        # writes site/ (git-ignored)
boxlang bxSites serve        # a local server that rebuilds on a change
```

`.github/workflows/docs.yml` builds it on every push to `development` that touches the docs and publishes `site/` to the `gh-pages` branch. The custom domain `bxtui.boxlang.io` comes from `docs/CNAME`, which the workflow copies into `site/` before it publishes (BxSites does not copy files without an extension).
