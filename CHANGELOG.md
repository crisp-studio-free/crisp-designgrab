# Changelog

## 1.0.0 — 2026-12-27

First public release.

- **Chrome extension (Manifest V3)** — permissions: `activeTab`, `scripting`, `storage`, `downloads` (no host permissions, no background worker)
  - One-click capture of the active page via `getComputedStyle` + CSS custom properties
  - Colors: frequency-sorted palette (hex / rgb / rgba), CSS custom property matching, role classification (background, text, border, brand, status), WCAG 2.x contrast check per text/background pair with AA / AAA levels and below-AA findings
  - Typography: font families with generic class, size scale, weights, line heights, letter spacing, up to 12 named text tokens (`display`, `heading-*`, `body`, `body-strong`, `body-sm`, `caption`…)
  - Spacing scale, border radii, box-shadow layers
  - Component recipes for button, input, card, navigation, link, badge and table — computed styles with paste-ready `.dg-*` CSS
  - Free: palette, typography, CSS variables copy, basic AI prompt
  - Pro (`CDGR-…` license key): spacing / radius / shadow tokens, component recipes, W3C DTCG `tokens.json`, Tailwind v4 `@theme`, `DESIGN.md`, Claude / Cursor / Lovable / v0 prompts, "Save design system for MCP"
- **Local stdio MCP server** (`mcp/server.mjs`, Node 18+, MCP 2025-06-18, zero runtime dependencies) — 4 tools: `list_captured_systems`, `get_design_tokens`, `get_component_recipes`, `build_ai_style_prompt`; `--list`, `--dir`, `--status`, `--activate`, `--deactivate`; Polar license keys (`CDGR-…`, 5 activations per key, 24h cache, 7-day offline grace)
- **Offline interactive demo** (`demo/index.html`) — three real captures produced by the extension engine, live DTCG / Tailwind / CSS variables / DESIGN.md / prompt output
- **Sample pages** (`samples/*.html`) — light SaaS, dark docs and warm commerce pages used by the demo and tests
- **Standalone verifier** (`node verify.mjs`)
