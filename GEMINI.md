# AniWear — Project Specification

## Overview

AniWear is a premium anime-inspired clothing e-commerce web application built with vanilla HTML, CSS, and JavaScript. It provides a Myntra/Ajio-like shopping experience with a dark cyberpunk anime aesthetic.

## Tech Stack

- **HTML5** — Semantic structure
- **CSS3** — Custom properties, Grid, Flexbox, animations
- **JavaScript (ES6+)** — Vanilla JS, no frameworks
- **Google Fonts** — Outfit + Orbitron
- **localStorage** — Client-side cart & wishlist persistence

## File Structure

```
Project_1/
├── index.html          # Homepage
├── catalog.html        # Product listing with filters
├── product.html        # Product detail page
├── cart.html           # Shopping cart
├── wishlist.html       # Saved items
├── Brand Guidelines    # Brand identity document
├── GEMINI.md           # This file
├── css/
│   └── style.css       # Complete design system + styles
├── js/
│   ├── app.js          # Product data, shared utilities, rendering
│   ├── cart.js         # Cart logic (localStorage)
│   ├── wishlist.js     # Wishlist logic (localStorage)
│   └── filters.js      # Catalog filtering & sorting
└── images/             # Generated product & hero images
```

## Pages

| Page | File | Description |
|------|------|-------------|
| Home | `index.html` | Hero banner, categories, trending products, newsletter |
| Catalog | `catalog.html` | Filterable product grid with sidebar |
| Product | `product.html` | Detail view with size picker, add to cart |
| Cart | `cart.html` | Cart items, quantities, price summary |
| Wishlist | `wishlist.html` | Saved items with move-to-cart |

## Features

- 🛍️ Product browsing with anime clothing catalog
- 🔍 Filter by category, anime series, price, size
- 🛒 Shopping cart with quantity management
- ❤️ Wishlist with localStorage persistence
- 📱 Fully responsive (mobile-first)
- ✨ Micro-animations and neon glow effects
- 🎨 Dark cyberpunk anime aesthetic

## Design Tokens

See `Brand Guidelines` for complete color palette, typography, and component specs.
