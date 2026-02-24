# Hero Section — Usage Guide

## File layout

```
lib/my_app_web/components/
  hero_component.ex     ← LiveComponent (mount/update/render + event handling)
  hero_layouts.ex       ← All 12 layout render functions + shared partials
lib/my_app/
  hero_config.ex        ← JSON file I/O, deep merge, revision tracking

priv/hero_configs/
  default.json          ← auto-created on first load
  homepage.json         ← named config
  homepage_1709123456_a3f9c2d1.json  ← revision snapshot
```

---

## Switching layouts

Set `"layout"` (integer 1–12) in the JSON file or via an override:

```heex
<%!-- Display-time switch, not persisted --%>
<.live_component module={MyAppWeb.HeroComponent} id="hero"
  overrides={%{"layout" => 6}} />
```

```elixir
# Persist the layout change
HeroConfig.save(%{"layout" => 6}, "homepage", new_file: false)
```

### Layout reference

| # | Description |
|---|-------------|
| 1 | Centred text, dual gradient blobs, announcement pill, no image |
| 2 | Split: left text + right app screenshot (bare), grid SVG bg |
| 3 | Split: left text + right app screenshot (ring-framed), grid SVG bg |
| 4 | 2-col grid: left text + right code editor mock, indigo gradient overlay |
| 5 | Centred text over full-bleed background photo + gradient blobs |
| 6 | Centred text + framed app screenshot below, gradient blobs |
| 7 | Centred text + bare app screenshot below, gradient blobs |
| 8 | Split: left text + right phone SVG mockup, grid SVG bg, "hiring" badge |
| 9 | Split grid: left text + right full-bleed photo, no nav |
| 10 | Split: left text + right full-bleed photo, skewed polygon divider, nav |
| 11 | Left text + right staggered 5-photo grid, radial SVG bg, single blob |
| 12 | Left text grid + right photo, indigo gradient overlay, skewed panel |

---

## Component attributes

```heex
<.live_component
  module={MyAppWeb.HeroComponent}
  id="hero"
  config_name="homepage"       <%!-- JSON file name, default: "default" --%>
  overrides={%{                <%!-- deep-merged, NOT persisted --%>
    "layout"       => 11,
    "title"        => "Custom Title",
    "theme"        => %{"accent" => %{"base" => "#10b981"}},
    "media"        => %{"screenshot_url" => "https://..."}
  }}
/>
```

---

## Full config schema

```json
{
  "layout": 1,

  "nav": {
    "show": true,
    "logo_url": "https://...",
    "logo_alt": "Your Company",
    "links": [
      {"label": "Product", "href": "#"},
      {"label": "Features", "href": "#"}
    ],
    "login": {"label": "Log in", "href": "#"}
  },

  "badge": {
    "text": "Announcing our next round of funding.",
    "link_text": "Read more",
    "link_href": "#"
  },

  "title": "Data to enrich your online business",
  "subtitle": "Anim aute id magna aliqua...",
  "primary_cta":   {"text": "Get started", "href": "#"},
  "secondary_cta": {"text": "Learn more",  "href": "#"},

  "media": {
    "screenshot_url":        "https://...",   // layouts 2, 3, 6, 7
    "screenshot_alt":        "App screenshot",
    "mobile_screenshot_url": "https://...",   // layout 8
    "bg_image_url":          "https://...",   // layout 5
    "photo_9_url":           "https://...",   // layout 9
    "photo_10_url":          "https://...",   // layout 10
    "photo_12_url":          "https://...",   // layout 12
    "photo_grid": [                           // layout 11 (5 URLs)
      "https://...", "https://...", "https://...", "https://...", "https://..."
    ]
  },

  "theme": {
    "accent":   {"base": "#6366f1", "hover": "#818cf8", "outline": "#6366f1"},
    "text": {
      "title":         "#ffffff",
      "subtitle":      "#9ca3af",
      "badge":         "#9ca3af",
      "secondary_cta": "#ffffff"
    },
    "ring":     {"base": "rgba(255,255,255,0.10)", "hover": "rgba(255,255,255,0.20)"},
    "gradient": {
      "top":    {"from": "#ff80b5", "to": "#9089fc", "opacity": "0.30", "direction": "to top right"},
      "bottom": {"from": "#ff80b5", "to": "#9089fc", "opacity": "0.30", "direction": "to top right"}
    }
  },

  "_meta": {
    "name": "homepage",
    "revision_id": "1709123456_a3f9c2d1",
    "created_at": "2024-02-28T12:00:00Z",
    "updated_at": "2024-02-28T12:05:00Z",
    "version": 3
  }
}
```

---

## Saving changes from a parent LiveView

```elixir
# Switch layout + change accent, overwrite in place
HeroConfig.save(
  %{"layout" => 9, "theme" => %{"accent" => %{"base" => "#f59e0b"}}},
  "homepage",
  new_file: false
)

# Save as a revision snapshot (original untouched)
HeroConfig.save(
  %{"layout" => 11, "title" => "We're hiring!"},
  "homepage",
  new_file: true
)
# → priv/hero_configs/homepage_1709999999_b2e4f1a8.json

# List all saved revisions for a config
HeroConfig.list_revisions("homepage")
# → ["homepage.json", "homepage_1709999999_b2e4f1a8.json"]
```

---

## Sending a save event from within the component

```javascript
// From a JS hook or admin UI
this.pushEvent("save_hero", {
  overrides: { layout: 4, title: "Supercharge your app" },
  new_file: false
})
```

---

## CSS custom properties set on the wrapper div

| Property | Used by |
|----------|---------|
| `--hero-accent` | CTA button bg, badge/pill link colour, hiring label |
| `--hero-accent-hover` | CTA button hover bg |
| `--hero-accent-outline` | CTA focus-visible ring |
| `--hero-text-title` | `<h1>` |
| `--hero-text-subtitle` | subtitle `<p>` |
| `--hero-text-badge` | announcement pill / badge text |
| `--hero-text-scta` | secondary CTA link |
| `--hero-ring` | pill border ring |
| `--hero-ring-hover` | pill border ring on hover |