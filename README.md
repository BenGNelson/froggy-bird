# froggy-bird

The **Anuran Field Simulator**: pilot a specimen along the wetland observation
transect. Each reed cleared logs one observation-hour. Endless, with cycling
field stations, a heron hazard, collectible flies, data-gap events,
certification ranks, and unlockable specimen skins.

A single vanilla-JS canvas module with zero dependencies and zero raster
assets. Extracted from [isitbensbirthday.com](https://isitbensbirthday.com)
(where it lives inside the Friday research-institute experience) so the game
has exactly one home; consumer sites vendor a tagged copy.

_AI-assisted build._

## Usage

```html
<link rel="stylesheet" href="froggy-bird.css">
<div id="game"></div>
<script src="froggy-bird.js"></script>
<script>
  window.FroggyBird.init(document.getElementById('game'));
</script>
```

`demo/index.html` is the reference harness (`make serve` → port 8091).

## API

```js
FroggyBird.init(el, opts?) // mounts into el, returns { pause, destroy }
FroggyBird.pause()         // pauses the active instance (e.g. tab hidden)
FroggyBird.destroy()       // removes listeners and empties the mount
```

One active instance per page; `init()` replaces any prior instance.

### Options

| Option | What it does |
|---|---|
| `storageKeys` | `{ best, skin }` localStorage keys (defaults `froggy-bird-*`) |
| `environments` | Replace the field-station array wholesale (colors + copy) |
| `environmentLines` | Override just each station's intercom line, by index |
| `skins` | Replace the specimen-skin array |
| `ranks` | Replace the certification-rank table |
| `strings` | Shallow-merge over every UI string (HUD, overlays, button) |

The config arrays are data-driven — one entry adds a station, skin, or rank.

### Theming

All styles are namespaced `.fb-*`. Set `--fb-*` custom properties on any
ancestor to theme it: `--fb-accent`, `--fb-accent-l`, `--fb-border`,
`--fb-text`, `--fb-muted`, `--fb-muted-l`, `--fb-chip-bg`, `--fb-chip-on-bg`,
`--fb-ui-font`. The fallback palette is the Institute's monochromatic green.

## Consumers

Sites vendor `froggy-bird.js` + `froggy-bird.css` (plus `VERSION` stamped to
`.version`) via their own `scripts/sync-froggy.sh`, pulling from a sibling
checkout of this repo. Vendored copies are never edited in place.

## Development

```bash
make serve   # demo harness on :8091
make test    # syntax check (containerized node), single-global check,
             # zero-raster check, forbidden-pattern scan
```

Bump `VERSION` and tag (`vX.Y.Z`) on any change — consumers' tests compare
their `.version` stamp against tags of this repo.
