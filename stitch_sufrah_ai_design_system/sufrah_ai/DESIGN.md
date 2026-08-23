---
name: Sufrah AI
colors:
  surface: '#f5fbf5'
  surface-dim: '#d5dcd6'
  surface-bright: '#f5fbf5'
  surface-container-lowest: '#ffffff'
  surface-container-low: '#eff5f0'
  surface-container: '#e9efea'
  surface-container-high: '#e4eae4'
  surface-container-highest: '#dee4df'
  on-surface: '#171d1a'
  on-surface-variant: '#3f4944'
  inverse-surface: '#2c322e'
  inverse-on-surface: '#ecf2ed'
  outline: '#6f7973'
  outline-variant: '#bfc9c2'
  surface-tint: '#226a50'
  primary: '#00432f'
  on-primary: '#ffffff'
  primary-container: '#0e5c43'
  on-primary-container: '#8cd2b2'
  inverse-primary: '#8fd5b5'
  secondary: '#805600'
  on-secondary: '#ffffff'
  secondary-container: '#feba4a'
  on-secondary-container: '#704b00'
  tertiary: '#3a3a37'
  on-tertiary: '#ffffff'
  tertiary-container: '#51514d'
  on-tertiary-container: '#c6c3bf'
  error: '#ba1a1a'
  on-error: '#ffffff'
  error-container: '#ffdad6'
  on-error-container: '#93000a'
  primary-fixed: '#aaf1d0'
  primary-fixed-dim: '#8fd5b5'
  on-primary-fixed: '#002115'
  on-primary-fixed-variant: '#00513a'
  secondary-fixed: '#ffddb0'
  secondary-fixed-dim: '#feba4a'
  on-secondary-fixed: '#281800'
  on-secondary-fixed-variant: '#614000'
  tertiary-fixed: '#e5e2dd'
  tertiary-fixed-dim: '#c8c6c2'
  on-tertiary-fixed: '#1c1c19'
  on-tertiary-fixed-variant: '#474743'
  background: '#f5fbf5'
  on-background: '#171d1a'
  surface-variant: '#dee4df'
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
The design system embodies "Quiet Confidence"—a fusion of high-end editorial food journalism and serene, data-driven health management. It avoids the typical "fitness app" neon energy in favor of a sophisticated, grounded aesthetic that feels like a premium physical magazine.

**Key Principles:**
- **Editorial Calm:** High use of generous negative space and structured layouts to reduce cognitive load.
- **Bilingual Fluidity:** Native-first support for both Arabic and English, ensuring the typography and visual hierarchy feel natural in both LTR and RTL orientations.
- **Tactile Minimalism:** While digital, the interface leverages warm tones and soft shadows to feel tangible and inviting.
- **Imagery as Content:** Photography is treated as a primary UI element, often used full-bleed or in large ratios to evoke appetite and health.

## Colors
The palette is rooted in a "Warm Sand" foundation, moving away from sterile whites to create an organic, premium feel. 

- **Deep Majlis Green** is the primary signal for action and brand identity, representing health and heritage. 
- **Saffron** serves as a high-intent accent, used exclusively for highlights or specific "chef's choice" AI recommendations.
- **Nutritional Semantic Colors** (Protein, Carbs, Fat) are calibrated to be distinct yet harmonious with the brand green, ensuring data visualizations don't disrupt the editorial aesthetic.

## Typography
This design system utilizes **IBM Plex Sans Arabic** for all languages to maintain a consistent mechanical yet humanistic rhythm. 

- **Headlines:** Use tight leading and heavy weights to create a strong editorial "masthead" look. 
- **Numerals:** For calorie counting and macro tracking, use tabular lining figures (heavy weight) to ensure data stays aligned and readable at a glance.
- **RTL Support:** Ensure line heights are generous enough to accommodate Arabic diacritics without clipping.

## Layout & Spacing
The layout relies on a strict **8pt grid** to maintain mathematical harmony, with a custom **20px outer margin** for mobile to provide more breathing room than standard 16px layouts.

- **Bilingual Mirroring:** All horizontal layouts must flip for Arabic. Icons indicating direction (arrows, chevrons) must be mirrored.
- **Safe Areas:** Adhere to system safe areas for notches and home indicators, ensuring the full-bleed photography extends behind these elements for a modern feel.
- **Content Width:** Maximize readability by limiting line lengths in body text to approximately 60 characters.

## Elevation & Depth
Depth is conveyed through **Ambient Shadows** and **Tonal Layering** rather than borders.

- **Soft Shadows:** Use a very large blur radius (24-32px) with low opacity (4-8%) using a tint of the Ink color. This makes cards appear to float gently above the warm sand background.
- **Sheet Architecture:** High-level details and inputs use bottom sheets with a 32px top radius, appearing to slide over the main interface.
- **Scrims:** Photography must feature a subtle linear gradient (from transparent to 40% black) at the bottom 30% of the image to ensure white text remains legible.

## Shapes
The shape language is sophisticated and modern, utilizing large radii to soften the technical nature of AI.

- **Cards:** 24px radius creates a friendly, premium feel. No borders are permitted; separation is achieved via shadow or background contrast.
- **Interactive Elements:** Buttons and Chips use a full pill-shape (999px) to distinguish them clearly from informational cards.
- **Photography:** Images within cards or lists should have a slightly smaller radius (20px) than their containers to create a nested, professional look.

## Components
- **Buttons:** Primary buttons are Solid Majlis Green with white text. Secondary buttons use the Brand Tint background with Green text. No icons unless necessary; if used, use fine-line (1pt) weights.
- **Chips:** Pill-shaped. Default state is Brand Tint; selected state is Solid Green. Used for dietary filters (e.g., Vegan, Keto).
- **Cards:** White surface, 24px radius, ambient shadow. Contents should follow the 20px internal padding rule.
- **Input Fields:** Minimalist design with a subtle 1px bottom stroke in Secondary Ink. Labels float above the input in `label-sm` style.
- **Nutrition Bars:** Linear indicators for macros. Use the specific Protein, Carb, and Fat hex codes. The background of the track should be a 10% opacity version of the macro color.
- **Icons:** Fine-line icons only (e.g., 24x24px with 1.5pt or 1pt stroke). No filled icons except for active navigation states.