# Design System — Northwind Analytics

> Captured from <samples/northwind-analytics.html> on 2026-12-27T01:47:03.234Z with Crisp DesignGrab v1.0.0.
> Viewport 1440×900 · 120 elements sampled across 122 elements.

## At a glance

- **Colors**: 13 tokens from 13 distinct values; 11 text/background pairs checked (3 below WCAG AA)
- **Typography**: 2 font families, 9 sizes, 12 text styles
- **Spacing**: 11 values · **Radius**: 4 values · **Shadows**: 1 values
- **Components**: 7 kinds, 16 recipes
- **CSS custom properties**: 29 captured

## Color

| Token | Value | Role | Evidence |
|---|---|---|---|
| `color.background.canvas` | `#f7f8fa` | background | 100001 background samples |
| `color.background.surface` | `#ffffff` | background | 13 background samples |
| `color.background.elevated` | `#f1f3f7` | background | 4 background samples |
| `color.background.subtle` | `#e3f4ea` | background | 4 background samples |
| `color.background.muted` | `#fbf0dc` | background | 2 background samples |
| `color.text.primary` | `#14181f` | text | 100041 text samples · 16.75:1 on #f7f8fa (AAA) |
| `color.text.secondary` | `#5b6474` | text | 29 text samples · 5.61:1 on #f7f8fa (AA) |
| `color.text.muted` | `#9aa1b2` | text | 5 text samples · 2.44:1 on #f7f8fa (Fail) |
| `color.border.default` | `#dfe3ea` | border | 17 border samples |
| `color.border.subtle` | `#c6ccd8` | border | 8 border samples |
| `color.brand.primary` | `#3f55d9` | brand / accent | accent · 11 samples · 5.98:1 on white · 3.51:1 on black |
| `color.success` | `#1f8a55` | status | status · 4 samples · 4.35:1 on white · 4.82:1 on black |
| `color.warning` | `#9a6412` | status | status · 2 samples · 4.99:1 on white · 4.21:1 on black |

### Contrast check (WCAG 2.x)

| Foreground | Background | Ratio | Level | Text |
|---|---|---|---|---|
| `#14181f` | `#ffffff` | 17.79:1 | AAA | "Northwind Analytics" (span) |
| `#5b6474` | `#ffffff` | 5.97:1 | AA | "Reports" (a) |
| `#5b6474` | `#f7f8fa` | 5.61:1 | AA | "Monthly recurring revenue, churn" (p) |
| `#9aa1b2` | `#ffffff` | 2.59:1 | Fail | "Workspace" (p) |
| `#1f8a55` | `#e3f4ea` | 3.81:1 | Fail | "+8.4%" (span) |
| `#f7f8fa` | `#3f55d9` | 5.63:1 | AA | "New report" (button) |
| `#14181f` | `#f7f8fa` | 16.75:1 | AAA | "Search reports, customers…" (input) |
| `#14181f` | `#f1f3f7` | 16.02:1 | AAA | "Overview" (a) |
| `#5b6474` | `#f1f3f7` | 5.37:1 | AA | "Stable" (span) |
| `#9a6412` | `#fbf0dc` | 4.42:1 | Fail | "Needs review" (span) |

**Below AA for normal text** (3 of 11 shown pairs):
- `#9aa1b2` on `#ffffff` — 2.59:1 on `p` "Workspace"
- `#1f8a55` on `#e3f4ea` — 3.81:1 on `span` "+8.4%"
- `#9a6412` on `#fbf0dc` — 4.42:1 on `span` "Needs review"

## Typography

| Family | Stack | Samples |
|---|---|---|
| `sans` | Inter, "Helvetica Neue", Arial, sans-serif | 81 |
| `mono` | ui-monospace, SFMono-Regular, Menlo, Consolas, monospace | 4 |

| Token | Size | Weight | Line height | Letter spacing | Used | Seen on |
|---|---|---|---|---|---|---|
| `typography.display` | 32px (2rem) | 700 | 1.188 (38px) | -0.6px | 1 | h1 |
| `typography.heading-1` | 28px (1.75rem) | 700 | 1.214 (34px) | -0.5px | 4 | div |
| `typography.heading-2` | 20px (1.25rem) | 700 | 1.4 (28px) | -0.2px | 3 | h2 |
| `typography.label-2` | 15px (0.9375rem) | 600 | 1.467 (22px) | 0 | 4 | h3, button |
| `typography.label` | 14px (0.875rem) | 600 | 1.429 (20px) | 0 | 5 | button, a |
| `typography.body-medium` | 14px (0.875rem) | 500 | 1.5 (21px) | 0 | 8 | a |
| `typography.body` | 14px (0.875rem) | 400 | 1.5 (21px) | 0 | 19 | td, input, textarea |
| `typography.body-strong` | 13px (0.8125rem) | 600 | 1.5 (19.5px) | 0 | 9 | div, label, button |
| `typography.body-alt` | 13px (0.8125rem) | 400 | 1.5 (19.5px) | 0 | 4 | td |
| `typography.body-alt-2` | 13px (0.8125rem) | 400 | 1.5 (19.5px) | 0 | 4 | a, span |
| `typography.caption` | 12px (0.75rem) | 600 | 1.5 (18px) | 0 | 13 | span, th |
| `typography.caption-2` | 12px (0.75rem) | 400 | 1.5 (18px) | 0 | 8 | p, span |

## Spacing

| Token | Value | Used | Contexts |
|---|---|---|---|
| `spacing.1` | 4px (0.25rem) | 8 | margin, gap |
| `spacing.1-5` | 6px (0.375rem) | 11 | margin, gap |
| `spacing.2` | 8px (0.5rem) | 33 | padding, margin, gap |
| `spacing.2-5` | 10px (0.625rem) | 28 | padding, gap |
| `spacing.3` | 12px (0.75rem) | 118 | padding, margin, gap |
| `spacing.3-5` | 14px (0.875rem) | 3 | margin |
| `spacing.3-75` | 15px (0.9375rem) | 2 | margin |
| `spacing.4` | 16px (1rem) | 16 | padding, gap |
| `spacing.5` | 20px (1.25rem) | 30 | padding, gap |
| `spacing.6` | 24px (1.5rem) | 11 | padding, margin, gap |
| `spacing.8` | 32px (2rem) | 8 | padding |

## Radius

| Token | Value | Used |
|---|---|---|
| `radius.sm` | 8px | 52 |
| `radius.md` | 10px | 28 |
| `radius.lg` | 14px | 28 |
| `radius.full` | 9999px | 32 |

## Shadows

| Token | Value | Used |
|---|---|---|
| `shadow.card` | `0px 1px 2px 0px rgba(20, 24, 31, 0.06), 0px 8px 24px 0px rgba(20, 24, 31, 0.06)` | 7 |

## Component recipes

Computed styles from representative elements on the page. Class names are placeholders — map them to your own components.

### Button — variant 1

Example content: "Share dashboard" · seen 2× on `button.btn.btn-primary`

```css
.dg-button {
  display: inline-flex;
  align-items: center;
  justify-content: center;
  gap: 8px;
  height: 38px;
  padding: 0 16px;
  font-family: Inter, "Helvetica Neue", Arial, sans-serif;
  font-size: 14px;
  font-weight: 600;
  line-height: 20px;
  color: rgb(247, 248, 250);
  background-color: rgb(63, 85, 217);
  border: 1px solid rgb(63, 85, 217);
  border-radius: 10px;
  cursor: pointer;
  transition: all;
}
```

### Button — variant 2

Example content: "New report" · seen 1× on `button.btn.btn-primary`

```css
.dg-button {
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 8px;
  height: 30px;
  padding: 0 10px;
  font-family: Inter, "Helvetica Neue", Arial, sans-serif;
  font-size: 13px;
  font-weight: 600;
  line-height: 20px;
  color: rgb(247, 248, 250);
  background-color: rgb(63, 85, 217);
  border: 1px solid rgb(63, 85, 217);
  border-radius: 8px;
  cursor: pointer;
  transition: all;
}
```

### Button — variant 3

Example content: "Export CSV" · seen 1× on `button.btn.btn-secondary`

```css
.dg-button {
  display: inline-flex;
  align-items: center;
  justify-content: center;
  gap: 8px;
  height: 38px;
  padding: 0 16px;
  font-family: Inter, "Helvetica Neue", Arial, sans-serif;
  font-size: 14px;
  font-weight: 600;
  line-height: 20px;
  color: rgb(20, 24, 31);
  background-color: rgb(255, 255, 255);
  border: 1px solid rgb(198, 204, 216);
  border-radius: 10px;
  cursor: pointer;
  transition: all;
}
```

### Input — variant 1

Example content: "Search reports, customers…" · seen 1× on `input.search`

```css
.dg-input {
  display: block;
  height: 36px;
  padding: 0 12px;
  font-family: Inter, "Helvetica Neue", Arial, sans-serif;
  font-size: 14px;
  font-weight: 400;
  line-height: 21px;
  color: rgb(20, 24, 31);
  background-color: rgb(247, 248, 250);
  border: 1px solid rgb(223, 227, 234);
  border-radius: 8px;
  cursor: text;
  transition: all;
}
```

### Input — variant 2

Example content: "Weekly revenue digest" · seen 1× on `input.input#r-name`

```css
.dg-input {
  display: block;
  height: 38px;
  padding: 0 12px;
  font-family: Inter, "Helvetica Neue", Arial, sans-serif;
  font-size: 14px;
  font-weight: 400;
  line-height: 21px;
  color: rgb(20, 24, 31);
  background-color: rgb(255, 255, 255);
  border: 1px solid rgb(198, 204, 216);
  border-radius: 10px;
  cursor: text;
  transition: all;
}
```

### Input — variant 3


```css
.dg-input {
  display: block;
  align-items: center;
  height: 38px;
  padding: 0 12px;
  font-family: Inter, "Helvetica Neue", Arial, sans-serif;
  font-size: 14px;
  font-weight: 400;
  line-height: 16.8px;
  color: rgb(20, 24, 31);
  background-color: rgb(255, 255, 255);
  border: 1px solid rgb(198, 204, 216);
  border-radius: 10px;
  transition: all;
}
```

### Card — variant 1


```css
.dg-card {
  display: block;
  padding: 20px;
  font-family: Inter, "Helvetica Neue", Arial, sans-serif;
  font-size: 15px;
  font-weight: 400;
  line-height: 22.5px;
  color: rgb(20, 24, 31);
  background-color: rgb(255, 255, 255);
  border: 1px solid rgb(223, 227, 234);
  border-radius: 14px;
  box-shadow: rgba(20, 24, 31, 0.06) 0px 1px 2px 0px, rgba(20, 24, 31, 0.06) 0px 8px 24px 0px;
  transition: all;
}
```

### Card — variant 2


```css
.dg-card {
  display: flex;
  align-items: center;
  justify-content: space-between;
  margin: 0 0 12px;
  font-family: Inter, "Helvetica Neue", Arial, sans-serif;
  font-size: 15px;
  font-weight: 400;
  line-height: 22.5px;
  color: rgb(20, 24, 31);
  transition: all;
}
```

### Navigation

Example content: "Workspace" · seen 2× on `nav.topnav`

```css
.dg-nav {
  display: flex;
  align-items: center;
  gap: 4px;
  font-family: Inter, "Helvetica Neue", Arial, sans-serif;
  font-size: 15px;
  font-weight: 400;
  line-height: 22.5px;
  color: rgb(20, 24, 31);
  transition: all;
}
```

### Link — variant 1

Example content: "Subscriptions" · seen 4× on `a`

```css
.dg-link {
  display: flex;
  align-items: center;
  padding: 0 10px;
  font-family: Inter, "Helvetica Neue", Arial, sans-serif;
  font-size: 14px;
  font-weight: 500;
  line-height: 21px;
  color: rgb(91, 100, 116);
  border-radius: 8px;
  cursor: pointer;
  transition: all;
}
```

### Link — variant 2

Example content: "Customers" · seen 3× on `a`

```css
.dg-link {
  display: flex;
  align-items: center;
  padding: 0 12px;
  font-family: Inter, "Helvetica Neue", Arial, sans-serif;
  font-size: 14px;
  font-weight: 500;
  line-height: 21px;
  color: rgb(91, 100, 116);
  border-radius: 8px;
  cursor: pointer;
  transition: all;
}
```

### Link — variant 3

Example content: "Documentation" · seen 3× on `a`

```css
.dg-link {
  display: block;
  font-family: Inter, "Helvetica Neue", Arial, sans-serif;
  font-size: 13px;
  font-weight: 400;
  line-height: 19.5px;
  color: rgb(91, 100, 116);
  cursor: pointer;
  transition: all;
}
```

### Badge — variant 1

Example content: "+8.4%" · seen 4× on `span.badge.badge-success`

```css
.dg-badge {
  display: inline-flex;
  align-items: center;
  padding: 0 8px;
  font-family: Inter, "Helvetica Neue", Arial, sans-serif;
  font-size: 12px;
  font-weight: 600;
  line-height: 18px;
  color: rgb(31, 138, 85);
  background-color: rgb(227, 244, 234);
  border-radius: 999px;
  transition: all;
}
```

### Badge — variant 2

Example content: "Stable" · seen 2× on `span.badge.badge-neutral`

```css
.dg-badge {
  display: inline-flex;
  align-items: center;
  padding: 0 8px;
  font-family: Inter, "Helvetica Neue", Arial, sans-serif;
  font-size: 12px;
  font-weight: 600;
  line-height: 18px;
  color: rgb(91, 100, 116);
  background-color: rgb(241, 243, 247);
  border-radius: 999px;
  transition: all;
}
```

### Badge — variant 3

Example content: "Needs review" · seen 2× on `span.badge.badge-warning`

```css
.dg-badge {
  display: inline-flex;
  align-items: center;
  padding: 0 8px;
  font-family: Inter, "Helvetica Neue", Arial, sans-serif;
  font-size: 12px;
  font-weight: 600;
  line-height: 18px;
  color: rgb(154, 100, 18);
  background-color: rgb(251, 240, 220);
  border-radius: 999px;
  transition: all;
}
```

### Table


```css
.dg-table {
  display: table;
  font-family: Inter, "Helvetica Neue", Arial, sans-serif;
  font-size: 14px;
  font-weight: 400;
  line-height: 21px;
  color: rgb(20, 24, 31);
  transition: all;
}
```

## Captured CSS custom properties

```css
:root {
  /* color */
  --nw-text-muted: #5b6474;
  --nw-border: #dfe3ea;
  --nw-text: #14181f;
  --nw-surface: #ffffff;
  --nw-brand: #3f55d9;
  --nw-text-subtle: #9aa1b2;
  --nw-surface-2: #f1f3f7;
  --nw-bg: #f7f8fa;
  --nw-border-strong: #c6ccd8;
  --nw-success: #1f8a55;
  --nw-success-soft: #e3f4ea;
  --nw-danger: #c0392f;
  --nw-danger-soft: #fbe7e5;
  --nw-on-brand: #f7f8fa;
  --nw-warning: #9a6412;
  --nw-warning-soft: #fbf0dc;
  --nw-brand-hover: #3346b8;

  /* typography */
  --nw-font-mono: ui-monospace, "SFMono-Regular", Menlo, Consolas, monospace;
  --nw-font-sans: "Inter", "Helvetica Neue", Arial, sans-serif;

  /* spacing */
  --nw-space-1: 4px;
  --nw-space-2: 8px;
  --nw-space-3: 12px;
  --nw-space-4: 16px;
  --nw-space-6: 24px;
  --nw-space-8: 32px;

  /* radius */
  --nw-radius-lg: 14px;
  --nw-radius-md: 10px;
  --nw-radius-sm: 8px;

  /* shadow */
  --nw-shadow-card: 0 1px 2px rgba(20, 24, 31, 0.06), 0 8px 24px rgba(20, 24, 31, 0.06);
}
```

## Handing this to an AI coding tool

- **Claude Code / Cursor / Claude Desktop**: add the Crisp DesignGrab MCP server (`node mcp/server.mjs`) to your MCP client, then call `list_captured_systems`, `get_design_tokens`, `get_component_recipes` or `build_ai_style_prompt`.
- **Tailwind CSS v4**: paste the generated `@theme` block (tokens/tailwind.css) after `@import "tailwindcss";`.
- **Design tools / token pipelines**: import `tokens.json`, which follows the W3C Design Tokens Community Group format.
