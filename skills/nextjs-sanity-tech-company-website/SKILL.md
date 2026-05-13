---
name: nextjs-sanity-tech-company-website
description: Use when building a B2B tech company website similar to jeneustech.com — covers the full proven stack (Next.js App Router, Sanity CMS, next-intl i18n, Tailwind v4, dark navy/teal design), section architecture, Sanity multilingual schema patterns, chatbot widget, Formspree contact form, SEO setup, and Vercel deployment
---

# Next.js + Sanity B2B Tech Company Website

## Overview

Proven pattern for a multilingual B2B tech company website, built and validated on **jeneustech.com**. Combines Next.js App Router with Sanity CMS for content, next-intl for i18n (EN/FR/ES), Tailwind v4 for styling, and Vercel for deployment.

---

## Tech Stack

| Layer       | Choice                           | Version |
|-------------|----------------------------------|---------|
| Framework   | Next.js (App Router)             | 16.x    |
| Language    | TypeScript                       | 5.x     |
| Styling     | Tailwind CSS v4                  | 4.x     |
| CMS         | Sanity                           | 5.x     |
| i18n        | next-intl                        | 4.x     |
| Forms       | react-hook-form + zod + Formspree| latest  |
| Icons       | lucide-react                     | 1.x     |
| Deployment  | Vercel                           | -       |
| E2E Tests   | Playwright                       | 1.x     |
| Unit Tests  | Vitest + @testing-library/react  | latest  |

---

## Design System

### Color Palette (`globals.css` — Tailwind v4 `@theme`)

```css
@import "tailwindcss";
@plugin "@tailwindcss/typography";

@theme {
  --color-navy:      #0D2B45;
  --color-navy-dark: #0a2038;
  --color-teal:      #0D9488;
  --color-teal-dark: #0b7a71;
  --color-dark:      #060e1a;
  --color-dark-card: #0a1628;
  --color-gold:      #E87328;

  --font-sans:    'Inter', system-ui, sans-serif;
  --font-display: 'Sora', system-ui, sans-serif;
}

body {
  background: #060e1a;
  color: #fff;
  overflow-x: hidden;
  font-family: var(--font-sans);
}
```

### Typography

- **Body font:** Inter (Google Font, `variable: '--font-inter'`)
- **Display/headings:** Sora (Google Font, `variable: '--font-sora'`)
- **Hero headline:** `clamp(36px, 4.2vw, 62px)`
- **Section headlines:** `clamp(28px, 3vw, 44px)`
- **Body text:** 15–16px; UI labels: 11px bold `tracking-[0.12em]` uppercase

### Visual Aesthetic

- Deep dark background (`#060e1a`) with subtle radial gradient overlays
- Teal accent glow: `rgba(13,148,136,0.04–0.35)` for borders, glows, chips
- Glassmorphism navbar: `backdrop-blur-xl bg-dark/70 border-b border-white/[0.07]`
- Grid overlay on hero: 1px teal lines at 72px intervals with radial fade mask
- Cards: `#0a1628` bg with teal border at low opacity (`rgba(13,148,136,0.2)`)
- Gold (`#E87328`) used sparingly for logo icon accent only

---

## Project Structure

```
src/
  app/
    [locale]/
      layout.tsx          # Locale layout: html, body, Navbar, Footer, ChatbotWidget
      page.tsx            # Homepage (all sections assembled here)
      about/page.tsx
      services/page.tsx
      services/[slug]/page.tsx
      blog/page.tsx
      blog/[slug]/page.tsx
      contact/page.tsx
    studio/[[...tool]]/page.tsx   # Embedded Sanity Studio
    globals.css
    layout.tsx            # Root layout — returns children only
    robots.ts
    sitemap.ts
  components/
    layout/
      Navbar.tsx
      Footer.tsx
    sections/
      Hero.tsx
      StatsStrip.tsx
      ClientsStrip.tsx
      ServicesGrid.tsx
      AboutSplit.tsx
      WhyUs.tsx           # (named WhyJeneus in original — rename per client)
      CtaBand.tsx
    ui/
      Button.tsx          # variant="primary" | "ghost"
      SectionLabel.tsx    # teal chip above section headings
    ContactForm.tsx       # react-hook-form + zod + Formspree
    ChatbotWidget.tsx     # Quick-reply chatbot with email capture
  lib/
    i18n-config.ts        # locales array + defaultLocale
    sanity/
      client.ts
      queries.ts
    utils.ts              # cn() = clsx + tailwind-merge
  sanity/
    schemas/
      service.ts
      blogPost.ts
      siteSettings.ts
      index.ts
    sanity.config.ts
  i18n/
    request.ts
    routing.ts
  middleware.ts           # next-intl locale routing middleware
  messages/
    en.json
    fr.json
    es.json
```

---

## i18n Setup

**Locales:** `['en', 'fr', 'es']` — adjust per project.

```ts
// src/lib/i18n-config.ts
export const locales = ['en', 'fr', 'es'] as const
export const defaultLocale = 'en'
```

All routes live under `src/app/[locale]/`. The locale layout renders `<html lang={locale}>` with `NextIntlClientProvider`.

Message namespaces in `src/messages/{locale}.json`: `nav`, `hero`, `services`, `footer`, `contact`, etc.

**Locale switcher** in Navbar replaces `pathname.split('/')[1]` with the new locale.

---

## Sanity: Multilingual Schema Pattern

All translatable content fields use an object with locale sub-fields:

```ts
defineField({
  name: 'title',
  type: 'object',
  fields: [
    { name: 'en', type: 'string', title: 'English' },
    { name: 'fr', type: 'string', title: 'French' },
    { name: 'es', type: 'string', title: 'Spanish' },
  ],
})
```

Same pattern applies to `summary` (text), `body` (block array), and any other locale-sensitive field.

**Core schemas:** `service`, `blogPost`, `siteSettings`

**Slug source:** `{ source: 'title.en' }` — always English as canonical slug.

**Ordering:** Services use `pillarNumber` for sort order.

---

## Homepage Section Order

Sections assemble top-to-bottom in `src/app/[locale]/page.tsx`:

1. `<Hero locale={locale} />` — full-screen, grid overlay, diagonal right panel (desktop)
2. `<StatsStrip />` — key metrics bar
3. `<ClientsStrip />` — client/partner logos
4. `<ServicesGrid services={services} locale={locale} />` — fetched from Sanity
5. `<AboutSplit />` — company story in two-column layout
6. `<WhyUs />` — differentiators grid
7. `<CtaBand locale={locale} />` — conversion banner
8. Contact section (inline JSX in page.tsx) with `<ContactForm formspreeId={...} />`

---

## Key Component Patterns

### Navbar
- `fixed top-0 z-50`, glassmorphism background
- Desktop: horizontal links + locale pills + CTA button
- Mobile: hamburger → full-screen overlay (`position: fixed inset-0`)
- Animated hamburger: translate + rotate spans

### Hero Background Layers (z-stacked)
```tsx
// Layer 0: radial teal glow + dark gradient
background: 'radial-gradient(ellipse 70% 55% at 72% 35%, rgba(13,148,136,0.08) ...'
// Layer 1: grid overlay with radial mask
backgroundImage: 'linear-gradient(rgba(13,148,136,0.04) 1px, ...)'
backgroundSize: '72px 72px'
maskImage: 'radial-gradient(ellipse 90% 75% at 50% 50%, black 20%, transparent 100%)'
// Layer 1: diagonal right panel (desktop only, clipPath polygon)
// Layer 2: vertical teal line at 42% from right
```

### Button Variants
```tsx
variant="primary"  // bg-teal rounded-full px-6 py-3
variant="ghost"    // border border-white/20 rounded-full
```

### ChatbotWidget
- Floating pill button: `fixed bottom-6 left-1/2 -translate-x-1/2 z-50 bg-teal`
- Panel: `fixed bottom-[88px] left-1/2 -translate-x-1/2 w-[380px]`
- `BOT_RESPONSES: Record<string, string[]>` — keyed by quick-reply text
- `QUICK_REPLIES` array: `{ label, text }` items
- Email detection regex → POST to Formspree with chat transcript
- Config: separate Formspree endpoint from contact form

### ContactForm
- `react-hook-form` + `zod` schema
- Submits to `https://formspree.io/f/${formspreeId}` with `Content-Type: application/json`
- Fields: name, email, company, service interest, message
- `NEXT_PUBLIC_FORMSPREE_ID` env var passed as prop from page

---

## SEO Setup

### Metadata (locale layout)
```tsx
export const metadata: Metadata = {
  title: { default: 'Company — Tagline', template: '%s | Company' },
  description: '...',
  metadataBase: new URL('https://yourdomain.com'),
  openGraph: { siteName: 'Company', locale: 'en_US', type: 'website' },
  alternates: { languages: { en: '/en', fr: '/fr', es: '/es' } },
}
```

### JSON-LD Organization Schema
Inline `<script type="application/ld+json">` in `<body>` inside locale layout.

### sitemap.ts
Dynamic — fetches Sanity service and blog slugs to include all content URLs.

---

## Environment Variables

```env
NEXT_PUBLIC_SANITY_PROJECT_ID=
NEXT_PUBLIC_SANITY_DATASET=production
SANITY_API_TOKEN=           # write token for studio mutations
NEXT_PUBLIC_FORMSPREE_ID=   # contact form endpoint ID
```

Chatbot Formspree ID is hardcoded in `ChatbotWidget.tsx` (separate form from contact form).

---

## vercel.json

```json
{
  "framework": "nextjs",
  "buildCommand": "next build",
  "outputDirectory": ".next"
}
```

---

## Common Mistakes

| Mistake | Fix |
|---------|-----|
| Tailwind v3 syntax (`@tailwind base`) | Use `@import "tailwindcss"` + `@theme {}` in globals.css |
| next-intl `useTranslations` in Server Component errors | v4 supports it natively — no `'use client'` needed for translations |
| Forgetting to `await params` | Next.js 16: `params` is a Promise — always `const { locale } = await params` |
| Sanity queries returning raw object | Resolve locale in GROQ: `title.${locale}` not just `title` |
| Same Formspree ID for chatbot + contact | Use separate Formspree forms — chatbot captures transcript, contact captures structured fields |
| Root layout wrapping with html/body | Root `layout.tsx` returns `children` only; locale layout owns `<html>/<body>` |

---

## Adapting for a New Client

1. Replace color palette in `@theme` (keep structure, swap hex values)
2. Update `messages/*.json` with client-specific copy
3. Rename `WhyJeneus` → `WhyClientName` section
4. Update Sanity schema service pillars for client's service lines
5. Update contact details in `page.tsx` contact section
6. Update JSON-LD organization schema in locale layout
7. Update `metadataBase` URL and OG metadata
8. Generate new Formspree form IDs for contact + chatbot
9. Update `BOT_RESPONSES` and `QUICK_REPLIES` in `ChatbotWidget.tsx` to match client's services
