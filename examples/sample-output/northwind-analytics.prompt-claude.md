# Design system brief — Northwind Analytics

You are implementing UI that matches the design system captured from samples/northwind-analytics.html on 2026-12-27T01:47:03.234Z.
Use the tokens below exactly — reference them through the CSS variables / Tailwind theme rather than hard-coded values, and do not add colors, fonts or spacing values that are not listed.

## Color tokens

| Token | Value | Evidence |
|---|---|---|
| `--color-bg-canvas` | `#f7f8fa` | 100001 background samples |
| `--color-bg-surface` | `#ffffff` | 13 background samples |
| `--color-bg-elevated` | `#f1f3f7` | 4 background samples |
| `--color-bg-subtle` | `#e3f4ea` | 4 background samples |
| `--color-bg-muted` | `#fbf0dc` | 2 background samples |
| `--color-text-primary` | `#14181f` | 100041 text samples · 16.75:1 on #f7f8fa (AAA) |
| `--color-text-secondary` | `#5b6474` | 29 text samples · 5.61:1 on #f7f8fa (AA) |
| `--color-text-muted` | `#9aa1b2` | 5 text samples · 2.44:1 on #f7f8fa (Fail) |
| `--color-border-default` | `#dfe3ea` | 17 border samples |
| `--color-border-subtle` | `#c6ccd8` | 8 border samples |
| `--color-brand-primary` | `#3f55d9` | accent · 11 samples · 5.98:1 on white · 3.51:1 on black |
| `--color-success` | `#1f8a55` | status · 4 samples · 4.35:1 on white · 4.82:1 on black |
| `--color-warning` | `#9a6412` | status · 2 samples · 4.99:1 on white · 4.21:1 on black |

## Typography

- Font families: Inter (Inter, "Helvetica Neue", Arial, sans-serif); ui-monospace (ui-monospace, SFMono-Regular, Menlo, Consolas, monospace)
- Type scale:
  - display: 32px / weight 700 / line-height 1.188 / letter-spacing -0.6px (h1)
  - heading-1: 28px / weight 700 / line-height 1.214 / letter-spacing -0.5px (div)
  - heading-2: 20px / weight 700 / line-height 1.4 / letter-spacing -0.2px (h2)
  - label-2: 15px / weight 600 / line-height 1.467 (h3)
  - label: 14px / weight 600 / line-height 1.429 (button)
  - body-medium: 14px / weight 500 / line-height 1.5 (a)
  - body: 14px / weight 400 / line-height 1.5 (td)
  - body-strong: 13px / weight 600 / line-height 1.5 (div)
  - body-alt: 13px / weight 400 / line-height 1.5 (td)
  - body-alt-2: 13px / weight 400 / line-height 1.5 (a)
  - caption: 12px / weight 600 / line-height 1.5 (span)
  - caption-2: 12px / weight 400 / line-height 1.5 (p)

## Shape & spacing

- Radius: sm 8px, md 10px, lg 14px, full 9999px
- Shadows: card 0px 1px 2px 0px rgba(20, 24, 31, 0.06), 0px 8px 24px 0px rgba(20, 24, 31, 0.06)
- Spacing: 4px, 6px, 8px, 10px, 12px, 14px, 15px, 16px, 20px, 24px, 32px

## Component recipes

### Button 1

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

### Button 2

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

### Button 3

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

### Input 1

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

### Input 2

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

### Input 3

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

### Card 1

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

### Card 2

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

### Link 1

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

### Link 2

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

### Link 3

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

### Badge 1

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

### Badge 2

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

### Badge 3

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

## Token definitions (Tailwind CSS v4 @theme)

```css
@theme {
  /* Color */
  --color-bg-canvas: #f7f8fa; /* 100001 background samples */
  --color-bg-surface: #ffffff; /* 13 background samples */
  --color-bg-elevated: #f1f3f7; /* 4 background samples */
  --color-bg-subtle: #e3f4ea; /* 4 background samples */
  --color-bg-muted: #fbf0dc; /* 2 background samples */
  --color-text-primary: #14181f; /* 100041 text samples · 16.75:1 on #f7f8fa (AAA) */
  --color-text-secondary: #5b6474; /* 29 text samples · 5.61:1 on #f7f8fa (AA) */
  --color-text-muted: #9aa1b2; /* 5 text samples · 2.44:1 on #f7f8fa (Fail) */
  --color-border-default: #dfe3ea; /* 17 border samples */
  --color-border-subtle: #c6ccd8; /* 8 border samples */
  --color-brand-primary: #3f55d9; /* accent · 11 samples · 5.98:1 on white · 3.51:1 on black */
  --color-success: #1f8a55; /* status · 4 samples · 4.35:1 on white · 4.82:1 on black */
  --color-warning: #9a6412; /* status · 2 samples · 4.99:1 on white · 4.21:1 on black */

  /* Typography */
  --font-sans: Inter, "Helvetica Neue", Arial, sans-serif; /* 81 text samples */
  --font-mono: ui-monospace, SFMono-Regular, Menlo, Consolas, monospace; /* 4 text samples */
  --font-weight-regular: 400; /* 36 samples */
  --font-weight-medium: 500; /* 8 samples */
  --font-weight-semibold: 600; /* 31 samples */
  --font-weight-bold: 700; /* 10 samples */
  --text-display: 2rem; /* 32px · h1 */
  --text-display--line-height: 1.188;
  --text-display--font-weight: 700;
  --text-display--letter-spacing: -0.0187em;
  --text-heading-1: 1.75rem; /* 28px · div */
  --text-heading-1--line-height: 1.214;
  --text-heading-1--font-weight: 700;
  --text-heading-1--letter-spacing: -0.0179em;
  --text-heading-2: 1.25rem; /* 20px · h2 */
  --text-heading-2--line-height: 1.4;
  --text-heading-2--font-weight: 700;
  --text-heading-2--letter-spacing: -0.01em;
  --text-label-2: 0.9375rem; /* 15px · h3 */
  --text-label-2--line-height: 1.467;
  --text-label-2--font-weight: 600;
  --text-label: 0.875rem; /* 14px · button */
  --text-label--line-height: 1.429;
  --text-label--font-weight: 600;
  --text-body-medium: 0.875rem; /* 14px · a */
  --text-body-medium--line-height: 1.5;
  --text-body-medium--font-weight: 500;
  --text-body: 0.875rem; /* 14px · td */
  --text-body--line-height: 1.5;
  --text-body--font-weight: 400;
  --text-body-strong: 0.8125rem; /* 13px · div */
  --text-body-strong--line-height: 1.5;
  --text-body-strong--font-weight: 600;
  --text-body-alt: 0.8125rem; /* 13px · td */
  --text-body-alt--line-height: 1.5;
  --text-body-alt--font-weight: 400;
  --text-body-alt-2: 0.8125rem; /* 13px · a */
  --text-body-alt-2--line-height: 1.5;
  --text-body-alt-2--font-weight: 400;
  --text-caption: 0.75rem; /* 12px · span */
  --text-caption--line-height: 1.5;
  --text-caption--font-weight: 600;
  --text-caption-2: 0.75rem; /* 12px · p */
  --text-caption-2--line-height: 1.5;
  --text-caption-2--font-weight: 400;

  /* Spacing */
  --spacing-1: 0.25rem; /* 4px · 8 uses · margin/gap */
  --spacing-1-5: 0.375rem; /* 6px · 11 uses · margin/gap */
  --spacing-2: 0.5rem; /* 8px · 33 uses · padding/margin/gap */
  --spacing-2-5: 0.625rem; /* 10px · 28 uses · padding/gap */
  --spacing-3: 0.75rem; /* 12px · 118 uses · padding/margin/gap */
  --spacing-3-5: 0.875rem; /* 14px · 3 uses · margin */
  --spacing-3-75: 0.9375rem; /* 15px · 2 uses · margin */
  --spacing-4: 1rem; /* 16px · 16 uses · padding/gap */
  --spacing-5: 1.25rem; /* 20px · 30 uses · padding/gap */
  --spacing-6: 1.5rem; /* 24px · 11 uses · padding/margin/gap */
  --spacing-8: 2rem; /* 32px · 8 uses · padding */

  /* Radius */
  --radius-sm: 0.5rem; /* 8px · 52 uses */
  --radius-md: 0.625rem; /* 10px · 28 uses */
  --radius-lg: 0.875rem; /* 14px · 28 uses */
  --radius-full: 9999px; /* 9999px · 32 uses */

  /* Shadow */
  --shadow-card: 0px 1px 2px 0px rgba(20, 24, 31, 0.06), 0px 8px 24px 0px rgba(20, 24, 31, 0.06); /* 7 uses */
}
```

## Rules

- Use `var(--color-…)`, `var(--text-…)`, `var(--radius-…)`, `var(--shadow-…)` or the matching Tailwind utilities for every color, font size, radius and shadow.
- Keep text contrast at WCAG AA (4.5:1 for body text, 3:1 for large text) using the text tokens paired with the background tokens above.
- Reuse the component recipes for buttons, inputs and cards; keep padding, radius and border treatment consistent.
- When something is not covered by the tokens, choose the nearest existing token instead of inventing a value.

## Task

Apply this design system to the UI you are building and explain which tokens you used.
