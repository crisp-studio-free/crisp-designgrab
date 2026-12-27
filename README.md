# Crisp DesignGrab

**One-click design system extractor for Chrome + a local MCP server for Claude Code, Cursor and Claude Desktop.**

Open any web page, click the toolbar icon, and Crisp DesignGrab reads the live page with `getComputedStyle` and its CSS custom properties. It turns what it finds into a palette with WCAG contrast checks, a named type scale, spacing / radius / shadow tokens and component recipes — and exports them as **W3C DTCG `tokens.json`**, **Tailwind CSS v4 `@theme`**, **`DESIGN.md`** and ready-to-paste prompts for **Claude, Cursor, Lovable and v0**.

Version 1.0.0 · CS Crisp Studio

[![Crisp DesignGrab — grab the design system of any page](assets/card.png)](https://crisp-studio-hub.pages.dev/crisp-designgrab/demo/)

- **Live demo (3 real captures, every export generated in your browser):** https://crisp-studio-hub.pages.dev/crisp-designgrab/demo/
- **Pro — US$29 one-time, lifetime, up to 5 devices:** https://buy.polar.sh/polar_cl_2neRapJaSD0Zd4l7Qfqvd1fHMmhfGn99Wdqkv12GpOh
- **Store:** https://crisp-studio-hub.pages.dev/
- **Official MCP Registry:** `io.github.crisp-studio-free/crisp-designgrab` (metadata listing — the MCP server bundle ships in the Pro package)
- **Support:** a27685608@gmail.com

![Crisp DesignGrab live demo — three captured sample pages](assets/demo-desktop.png)

## This repository is the public showcase

| Path | What it is |
| --- | --- |
| `assets/card.png` · `assets/demo-desktop.png` | Product card (1200×675) and live demo screenshot (1440×900) |
| `examples/sample-output/` | Real exports produced by Crisp DesignGrab 1.0.0 from the bundled sample pages — DTCG `tokens.json` (all three samples), Tailwind v4 `@theme`, `DESIGN.md` and the Claude / Cursor prompts (Northwind Analytics) |
| `examples/claude-code-mcp-add.sh` · `cursor-mcp.json` · `claude_desktop_config.json` | MCP client configs for the local server |
| `LICENSE` · `CHANGELOG.md` | License terms and release notes |

**Not in this repository:** the Chrome extension source (`extension/`), the MCP server bundle (`mcp/server.mjs`), the offline demo HTML and the release ZIP (`crisp-designgrab-1.0.0.zip`, 31 files, 327,057 bytes) are **not** published here. They ship in the Pro package that Polar delivers after checkout.

## What a capture gives you

| | Free | Pro — US$29 lifetime |
| --- | --- | --- |
| One-click capture, palette, typography, WCAG contrast | ✓ | ✓ |
| Copy CSS variables · basic AI prompt | ✓ | ✓ |
| Spacing / radius / shadow tokens · component recipes | — | ✓ |
| DTCG `tokens.json` · Tailwind v4 `@theme` · `DESIGN.md` | — | ✓ |
| Claude / Cursor / Lovable / v0 prompts | — | ✓ |
| Save for MCP · all 4 MCP tools | list only | ✓ |

### 1 · Capture

Click the toolbar icon — the popup extracts the active tab automatically.

- **Design** — palette swatches (click to copy a hex), WCAG contrast pairs with AA / AAA levels and below-AA findings, type scale with live previews, and (Pro) spacing / radius / shadow tokens plus component recipes with copyable CSS.
- **Export** — copy or download CSS variables (Free), and with Pro: DTCG `tokens.json`, Tailwind v4 `@theme`, `DESIGN.md`, Claude / Cursor / Lovable / v0 prompts. **Save design system for MCP** writes one file to `~/Downloads/crisp-designgrab/design-systems/<slug>.designgrab.json`.
- **MCP** — setup snippets for Claude Code, Cursor and Claude Desktop.

The extension is Manifest V3 with four permissions — `activeTab`, `scripting`, `storage`, `downloads` — and **no host permissions and no background worker**. Nothing runs until you open the popup, and browser-internal pages (`chrome://`, the Web Store) cannot be read. Everything runs on your machine: no servers, no telemetry, no uploads. The only network request the product can make is the Polar license check (activate / validate / deactivate).

Activate Pro in the popup footer: **I have a key** → paste the `CDGR-…` key from your Polar receipt → **Activate**. One key covers 5 devices; **Deactivate this device** releases the slot in one click.

### 2 · Export

The four output formats, from the same capture:

- **W3C DTCG `tokens.json`** — `color` (background / text / border / brand / status / other), `typography` composites, `spacing`, `radius` and `shadow` groups. The source URL, capture time and the page's CSS custom properties travel in `$extensions["dev.crispstudio.designgrab"]`.
- **Tailwind CSS v4 `@theme`** — `--color-*`, `--font-*`, `--text-*` (with `--line-height`, `--font-weight`, `--letter-spacing`), `--radius-*`, `--shadow-*`.
- **`DESIGN.md`** — the human-readable spec: color table with evidence and contrast, typography scale, shape & spacing, component recipes.
- **AI prompts** — a token-exact brief for Claude, Cursor (`.mdc`), Lovable or v0, with optional `feature/task` appended.

```json
{
  "color": {
    "$type": "color",
    "background": { "canvas": { "$value": "#f7f8fa", "$description": "100001 background samples" } },
    "text": { "primary": { "$value": "#14181f", "$description": "16.75:1 on #f7f8fa (AAA)" } },
    "brand": { "primary": { "$value": "#3f55d9", "$description": "accent · 5.98:1 on white" } },
    "status": { "success": { "$value": "#1f8a55" } }
  },
  "typography": {
    "$type": "typography",
    "display": {
      "$value": {
        "fontFamily": ["Inter", "Helvetica Neue", "Arial", "sans-serif"],
        "fontSize": { "value": 32, "unit": "px" },
        "fontWeight": 700,
        "letterSpacing": { "value": -0.6, "unit": "px" },
        "lineHeight": 1.188
      }
    }
  },
  "spacing": { "$type": "dimension", "4": { "$value": { "value": 16, "unit": "px" } } },
  "radius": { "$type": "dimension", "sm": { "$value": { "value": 8, "unit": "px" } } }
}
```

```css
@import "tailwindcss";

@theme {
  --color-bg-canvas: #f7f8fa;
  --color-text-primary: #14181f;
  --color-brand-primary: #3f55d9;
  --font-sans: Inter, "Helvetica Neue", Arial, sans-serif;
  --text-display: 2rem;
  --text-display--line-height: 1.188;
  --text-display--font-weight: 700;
  --radius-md: 0.625rem;
  --shadow-card: 0px 1px 2px 0px rgba(20, 24, 31, 0.06), 0px 8px 24px 0px rgba(20, 24, 31, 0.06);
}
```

### 3 · Sample outputs in this repository

The three bundled sample pages were captured by the real extension engine (1440×900):

| Sample | Elements sampled | Colors | CSS variables | Text styles | Contrast pairs (below AA) | Recipes |
| --- | --- | --- | --- | --- | --- | --- |
| **Northwind Analytics** — light SaaS | 120 / 122 | 13 | 29 | 12 | 11 (3) | 16 |
| **Aperture Docs** — dark docs | 124 / 124 | 18 | 28 | 12 | 18 (2) | 13 |
| **Harbor Supply Co.** — warm commerce | 140 / 140 | 17 | 31 | 12 | 15 (3) | 13 |

`examples/sample-output/northwind-analytics.*` contains the DTCG `tokens.json`, Tailwind v4 `@theme`, `DESIGN.md`, Claude prompt and Cursor `.mdc` for Northwind Analytics; `aperture-docs.tokens.json` and `harbor-supply.tokens.json` are the DTCG tokens for the other two. Open the [live demo](https://crisp-studio-hub.pages.dev/crisp-designgrab/demo/) to switch samples and export formats in the browser.

## How a capture is computed

- **Colors** — every visible element's computed `color`, `background-color` and border colors are merged by canonical RGBA value (alpha rounded to 2 decimals; `#hex` and `rgb()` for the same color collapse into one) and sorted by frequency. The body background and text color anchor `background.canvas` and `text.primary`; saturated accents become `brand.*`, with hue-based `status.success / warning / danger`.
- **Contrast** — each element with text produces a foreground/background pair (the background is the first opaque ancestor). Ratios use the WCAG 2.x relative-luminance formula: `AAA` ≥ 7:1, `AA` ≥ 4.5:1, `AA Large` ≥ 3:1 for 24px+ or 18.7px+ bold, otherwise `Fail`.
- **Typography** — samples are merged by size + weight + family (most frequent line-height and letter-spacing win). At most 12 tokens are kept: the 3 largest sizes plus the most frequent styles, named `display`, `heading-1…`, `body`, `body-strong`, `body-medium`, `body-sm`, `caption`.
- **Spacing** — padding, margin and gap values in whole or half pixels (layout noise such as `23.19px` is dropped).
- **Radii** — corner radii sorted ascending and named `xs … 3xl`, with `full` for pills and circles.
- **Shadows** — `box-shadow` values parsed into layers (color, offsets, blur, spread, inset) so they can be emitted as DTCG `shadow` tokens.
- **Components** — representative elements are matched by tag / role / class (`button`, `input`, `card`, `nav`, `link`, `badge`, `table`), de-duplicated by style signature and rendered as `.dg-<kind>` CSS.

## Local MCP server (Pro package)

`mcp/server.mjs` reads your capture folder (default `~/Downloads/crisp-designgrab/design-systems/`) and serves it over stdio (MCP 2025-06-18, Node 18+, zero runtime dependencies — one 895,810-byte esbuild bundle).

**Claude Code**

```bash
claude mcp add crisp-designgrab -- node /absolute/path/to/crisp-designgrab/mcp/server.mjs
node /absolute/path/to/crisp-designgrab/mcp/server.mjs --activate CDGR-XXXXXXXX-XXXX-XXXX-XXXX-XXXXXXXXXXXX
```

**Cursor / Claude Desktop** — see [`examples/cursor-mcp.json`](examples/cursor-mcp.json) and [`examples/claude_desktop_config.json`](examples/claude_desktop_config.json).

### MCP tools

| Tool | What it returns | Tier |
| --- | --- | --- |
| `list_captured_systems` | Captured systems with slug, source URL, capture time and token counts | Free (metadata + counts) |
| `get_design_tokens` | Tokens in W3C DTCG JSON, Tailwind v4 `@theme`, CSS variables or the raw snapshot — `category`: `all`, `color`, `typography`, `spacing`, `radius`, `shadow`, `css-variables` | Pro |
| `get_component_recipes` | Button, input, card, nav, link, badge and table recipes as JSON or paste-ready CSS (`component`, `format: json\|css`) | Pro |
| `build_ai_style_prompt` | Prompt for `claude`, `cursor`, `lovable`, `v0` or `basic`, with an optional `task` appended | Pro |

### CLI flags

```bash
node mcp/server.mjs --list                 # list captured systems in the capture folder
node mcp/server.mjs --dir <path>           # read captures from another folder
node mcp/server.mjs --status               # license status + capture folder
node mcp/server.mjs --activate CDGR-...    # activate this device
node mcp/server.mjs --deactivate           # release this device's activation
node mcp/server.mjs --version | --help
```

### Environment variables

| Variable | Default | Purpose |
| --- | --- | --- |
| `CRISP_DESIGGRAB_DIR` | `~/Downloads/crisp-designgrab/design-systems` | Folder the server reads captures from |
| `CRISP_DESIGGRAB_LICENSE_KEY` | — | Polar license key (`CDGR-…`) for Pro |
| `CRISP_DESIGGRAB_MCP_LICENSE_KEY` | — | Same key, alternative name |
| `CRISP_DESIGGRAB_HOME` | `~/.crisp-designgrab` | Where `license.json` is stored (0600) |
| `CRISP_DESIGGRAB_OFFLINE=1` | — | Never contact the license server; honour the 7-day cached grace |

### Capture folder formats

The server recognises any of these inside the capture folder:

- `<slug>.designgrab.json` — written by **Save design system for MCP** (snapshot + DTCG tokens)
- `<slug>.json` — a raw snapshot saved from the popup
- `<slug>.tokens.json` — a DTCG tokens file exported from the popup (or any DTCG file with `color` / `typography` groups)

## Verified on the 1.0.0 build

- `tsc --noEmit` passes; 51 unit / integration tests pass — core (8), format (8), library (5), license (25, against a mock Polar server), MCP protocol (5, real spawned stdio server).
- `node verify.mjs` from the unzipped release passes 401 checks.
- Playwright runs on the real samples and extension popup: extraction PASS on all 3 sample pages, 39/39 demo interaction checks, 62/62 extension UI checks, 0 console errors.
- Release ZIP: 327,057 bytes, 31 files. Offline demo: one 246,788-byte HTML file with zero external requests.

**What is not verified yet:** there have been **0 paid sales** at the time of this release. A real purchase → `CDGR-…` license key → `--activate` round trip has not been tested end to end (activation is covered against a mock Polar server; the live checkout was checked showing a $29 one-time total). The Chrome Web Store listing is not published — the extension installs unpacked from the ZIP.

## License

See [LICENSE](LICENSE). Captures of pages you own or are allowed to inspect are yours; respect the terms of the sites you capture. The Pro extension files, the MCP bundle and the ZIP may not be redistributed.

---

© 2026 CS Crisp Studio · https://crisp-studio-hub.pages.dev/ · a27685608@gmail.com
