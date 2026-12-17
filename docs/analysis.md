# Layout Analysis

> **Trust note:** The analysis target is **untrusted** and was fetched **once**, during the analysis phase only. The deployed artifact never contacts the target at runtime.
>
> **Snapshot note:** At the time of writing, the saved snapshot (`reference/source.html.txt`, `reference/headers.txt`, screenshots) was not present in the repository, so nothing could be observed directly. Every value below is therefore marked **derived** (a sensible default for a sparse page). Replace a value and mark it **observed** only once it is confirmed against the snapshot.

Legend: **observed** = taken from the saved reference snapshot; **derived** = defined here as a default because it was not observed.

## Section Inventory (document order)

| Order | Landmark element | Purpose | Notes |
|-------|------------------|---------|-------|
| 1 | `<header>` | Site title / top navigation | derived; not observed |
| 2 | `<main>` hero | Primary heading and intro text | derived; not observed |
| 3 | `<main>` content sections | Body content | derived; not observed |
| 4 | `<footer>` | Closing information | derived; not observed |

## Color Tokens

| Token | Hex | Status |
|-------|-----|--------|
| `--color-bg` | `#ffffff` | derived |
| `--color-text` | `#1a1a1a` | derived |
| `--color-primary` | `#0b5fff` | derived |
| `--color-muted` | `#6b7280` | derived |
| `--color-border` | `#e5e7eb` | derived |

## Typography Tokens

| Token | Value | Status |
|-------|-------|--------|
| `--font-family-base` | `system-ui, -apple-system, "Segoe UI", Roboto, Helvetica, Arial, sans-serif` | derived |
| `--font-size-base` | `16px` (1rem) | derived |
| `--font-size-h1` | `32px` (2rem) | derived |
| `--font-size-h2` | `24px` (1.5rem) | derived |
| `--font-size-small` | `14px` (0.875rem) | derived |
| `--font-weight-regular` | `400` | derived |
| `--font-weight-bold` | `700` | derived |
| `--line-height-base` | `1.5` | derived |
| `--line-height-heading` | `1.2` | derived |

## Spacing Scale

| Token | px | rem | Status |
|-------|----|-----|--------|
| `--space-1` | 4 | 0.25 | derived |
| `--space-2` | 8 | 0.5 | derived |
| `--space-3` | 12 | 0.75 | derived |
| `--space-4` | 16 | 1 | derived |
| `--space-5` | 24 | 1.5 | derived |
| `--space-6` | 32 | 2 | derived |
| `--space-7` | 48 | 3 | derived |
| `--space-8` | 64 | 4 | derived |

## Container Width

| Token | Value | Status |
|-------|-------|--------|
| `--container-max` | `960px` | derived |
| Horizontal padding | `--space-4` (16px) | derived |

## Breakpoints

| Token | Value | Status |
|-------|-------|--------|
| `--bp-sm` | `480px` | derived |
| `--bp-md` | `768px` | derived |
| `--bp-lg` | `1024px` | derived |
