---
name: Sufrah AI Dark
colors:
  surface: '#141B18'
  surface-dim: '#0f1412'
  surface-bright: '#1C2521'
  surface-container-lowest: '#0a0f0d'
  surface-container-low: '#181d1a'
  surface-container: '#1E2925'
  surface-container-high: '#262b29'
  surface-container-highest: '#313633'
  on-surface: '#F2F5F3'
  on-surface-variant: '#A8B2AD'
  inverse-surface: '#dfe4e0'
  inverse-on-surface: '#2c322f'
  outline: '#87948c'
  outline-variant: '#3e4943'
  surface-tint: '#74d9b0'
  primary: '#74d9b0'
  on-primary: '#003827'
  primary-container: '#39a27c'
  on-primary-container: '#003121'
  inverse-primary: '#006c4e'
  secondary: '#feba4a'
  on-secondary: '#442c00'
  secondary-container: '#c18513'
  on-secondary-container: '#3b2500'
  tertiary: '#ffb3ae'
  on-tertiary: '#5d1717'
  tertiary-container: '#d7746f'
  on-tertiary-container: '#541011'
  error: '#ffb4ab'
  on-error: '#690005'
  error-container: '#93000a'
  on-error-container: '#ffdad6'
  primary-fixed: '#91f6cb'
  primary-fixed-dim: '#74d9b0'
  on-primary-fixed: '#002115'
  on-primary-fixed-variant: '#00513a'
  secondary-fixed: '#ffddb0'
  secondary-fixed-dim: '#feba4a'
  on-secondary-fixed: '#281800'
  on-secondary-fixed-variant: '#614000'
  tertiary-fixed: '#ffdad7'
  tertiary-fixed-dim: '#ffb3ae'
  on-tertiary-fixed: '#400206'
  on-tertiary-fixed-variant: '#7b2d2b'
  background: '#0f1412'
  on-background: '#dfe4e0'
  surface-variant: '#313633'
  primary-text: '#F2F5F3'
  brand-green: '#178A66'
typography:
  display-lg:
    fontFamily: IBM Plex Sans Arabic
    fontSize: 34px
    fontWeight: '700'
    lineHeight: 40px
    letterSpacing: -0.02em
  display-md:
    fontFamily: IBM Plex Sans Arabic
    fontSize: 28px
    fontWeight: '700'
    lineHeight: 34px
    letterSpacing: -0.01em
  body-lg:
    fontFamily: IBM Plex Sans Arabic
    fontSize: 16px
    fontWeight: '500'
    lineHeight: 24px
  body-md:
    fontFamily: IBM Plex Sans Arabic
    fontSize: 15px
    fontWeight: '400'
    lineHeight: 22px
  label-bold:
    fontFamily: IBM Plex Sans Arabic
    fontSize: 13px
    fontWeight: '600'
    lineHeight: 16px
  label-sm:
    fontFamily: IBM Plex Sans Arabic
    fontSize: 12px
    fontWeight: '600'
    lineHeight: 14px
  numeral-xl:
    fontFamily: IBM Plex Sans Arabic
    fontSize: 32px
    fontWeight: '700'
    lineHeight: 32px
rounded:
  sm: 0.25rem
  DEFAULT: 0.5rem
  md: 0.75rem
  lg: 1rem
  xl: 1.5rem
  full: 9999px
spacing:
  base: 8px
  margin-mobile: 20px
  gutter: 16px
  stack-sm: 8px
  stack-md: 16px
  stack-lg: 24px
  stack-xl: 40px
---

## Brand & Style
The dark mode variation of this design system pivots from "Warm Sand" to "Obsidian & Emerald," maintaining its **Quiet Confidence** through a deep, atmospheric palette. It evolves the editorial food journalism aesthetic into a "Late Night Table" feel—intimate, premium, and focused.

**Key Principles:**
- **Nocturnal Elegance:** High-contrast text against deep organic greens creates a focused environment that reduces eye strain while maintaining a high-end feel.
- **Luminous Priority:** By using a dark background, brand colors and food photography "glow," drawing the eye to content and actions with greater precision.
- **Bilingual Fluidity:** Maintains native-first support for Arabic and English, ensuring the mechanical rhythm of the typography remains grounded and legible in low-light conditions.
- **Sophisticated Depth:** Depth is achieved through subtle shifts in dark values rather than harsh borders, preserving the tactile minimalism of the original system.

## Colors
The color strategy shifts to a "Deep Forest" foundation. The background is nearly black but retains a green undertone to keep the brand's organic soul.

- **Background (#0C110F):** A rich, dark base that provides maximum contrast for content.
- **Surfaces (#141B18):** Subtle elevation tiers are created by slightly lighter greens, providing structure without breaking the dark immersion.
- **Primary Text (#F2F5F3):** An off-white, slightly tinted neutral to prevent the "vibrancy" or "bleeding" effect of pure white on black.
- **Brand Green (#178A66):** Brightened specifically for dark mode to ensure it meets accessibility standards while serving as a vibrant signal for AI-driven actions and health markers.
- **Saffron:** Retained as a secondary highlight for premium AI recommendations.

## Typography
This design system continues to use **IBM Plex Sans Arabic** to provide a disciplined, modern structure. 

- **Weight & Legibility:** In dark mode, light text on dark backgrounds can appear slightly bolder due to "halation." Weights are carefully chosen to remain crisp; avoid using ExtraBold for body text.
- **Numerals:** Heavyweight tabular lining figures are essential for macro tracking, ensuring numbers remain aligned in dynamic data displays.
- **Arabic Optimization:** Line heights are maintained at a generous ratio to prevent clipping of diacritics, which are more visible and critical in high-contrast dark settings.

## Layout & Spacing
The spacing rhythm relies on an **8pt grid** to maintain mathematical harmony. In dark mode, whitespace (or "darkspace") is even more critical to prevent the UI from feeling cramped or heavy.

- **Mobile Margins:** A 20px outer margin is strictly enforced to give the "editorial" content room to breathe against the screen edges.
- **Fluidity:** Layouts must be fully mirrored for Arabic (RTL). Ensure that the visual weight of elements feels balanced when flipped.
- **Content Density:** Maintain a maximum line length of 60 characters for body text to ensure high readability during focused consumption of nutritional data.

## Elevation & Depth
In dark mode, shadows are less effective. Depth is primarily conveyed through **Tonal Layering** and **Luminous Accents**.

- **Tonal Layers:** Higher elevation elements use lighter surface colors (e.g., `#1C2521`). The "closer" the object is to the user, the lighter its green-tinted background becomes.
- **Ambient Glows:** Instead of black shadows, use a very subtle, low-opacity (10%) glow using the Primary Green for floating action buttons or active cards to suggest light emission.
- **Scrims:** On photography, use a dark-to-transparent gradient (starting from `#0C110F` at 60% opacity) to ensure the `Primary Text` remains legible over varied image backgrounds.

## Shapes
The shape language remains sophisticated and rounded to contrast the "mechanical" nature of the typeface.

- **Cards:** A 24px (`rounded-xl`) radius is the standard for content containers, creating a friendly, modern container for food and data.
- **Pill-Shapes:** Used exclusively for interactive elements (Buttons, Chips) to distinguish them from static information cards.
- **Nested Radii:** Internal elements (like images inside cards) should use a 16px-20px radius to maintain a professional, nested visual harmony.

## Components
- **Buttons:** Primary buttons are Solid Brand Green (`#178A66`) with the base background color (`#0C110F`) for text to ensure maximum punch. Secondary buttons use a subtle green outline or a 10% opacity green fill.
- **Chips:** Full pill-shape. Default state is Surface-Bright (`#1C2521`); selected state is Solid Brand Green.
- **Cards:** Surface color (`#141B18`) with no border. Elevation is signaled by the slight color shift from the background.
- **Input Fields:** A 1px bottom stroke in `on-surface-variant`. When active, the stroke transforms into a 2px Brand Green line.
- **Nutrition Bars:** High-saturation macro colors (Protein, Carbs, Fat) are used for the indicators, while the "track" background uses a 15% opacity version of the color to ensure it is visible against the dark surfaces.
- **Icons:** Use fine-line (1pt to 1.5pt) stroke weights. Avoid filled icons to maintain the "airy" editorial feel against the heavy background.