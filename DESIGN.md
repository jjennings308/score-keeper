---
name: ScoreKeeper
description: A calm, crisp scoring ledger for game nights.
colors:
  ledger-indigo: "#4338ca"
  ledger-indigo-ink: "#3730a3"
  ledger-indigo-deep: "#312e81"
  ledger-indigo-focus: "#4f46e5"
  ledger-indigo-mist: "#eef2ff"
  ledger-indigo-glow: "#e0e7ff"
  paper: "#f8fafc"
  sheet: "#ffffff"
  rule: "#e2e8f0"
  wash: "#f1f5f9"
  field-edge: "#94a3b8"
  pencil: "#64748b"
  graphite: "#475569"
  charcoal: "#334155"
  ink: "#0f172a"
  tally-green: "#15803d"
  green-mist: "#dcfce7"
  penalty-red: "#dc2626"
  red-mist: "#fef2f2"
  marker-yellow: "#fefce8"
  marker-ink: "#a16207"
  dealer-amber: "#fef3c7"
  dealer-amber-ink: "#92400e"
typography:
  display:
    fontFamily: "Outfit, ui-sans-serif, system-ui, sans-serif"
    fontSize: "1.875rem"
    fontWeight: 600
    lineHeight: "2.25rem"
    letterSpacing: "0em"
  headline:
    fontFamily: "Outfit, ui-sans-serif, system-ui, sans-serif"
    fontSize: "1.125rem"
    fontWeight: 600
    lineHeight: "1.75rem"
    letterSpacing: "0em"
  brand:
    fontFamily: "Outfit, ui-sans-serif, system-ui, sans-serif"
    fontSize: "1.25rem"
    fontWeight: 700
    lineHeight: "1.75rem"
    letterSpacing: "-0.025em"
  body:
    fontFamily: "\"Work Sans\", ui-sans-serif, system-ui, sans-serif"
    fontSize: "0.875rem"
    fontWeight: 400
    lineHeight: "1.25rem"
    letterSpacing: "0em"
  body-strong:
    fontFamily: "\"Work Sans\", ui-sans-serif, system-ui, sans-serif"
    fontSize: "0.875rem"
    fontWeight: 600
    lineHeight: "1.25rem"
    letterSpacing: "0em"
  field:
    fontFamily: "\"Work Sans\", ui-sans-serif, system-ui, sans-serif"
    fontSize: "1rem"
    fontWeight: 400
    lineHeight: "1.5rem"
    letterSpacing: "0em"
  label:
    fontFamily: "\"Work Sans\", ui-sans-serif, system-ui, sans-serif"
    fontSize: "0.75rem"
    fontWeight: 600
    lineHeight: "1rem"
    letterSpacing: "0.05em"
rounded:
  sm: "4px"
  md: "6px"
  lg: "8px"
  xl: "12px"
  2xl: "16px"
  full: "9999px"
spacing:
  xs: "4px"
  sm: "8px"
  md: "16px"
  lg: "24px"
  xl: "32px"
components:
  button-primary:
    backgroundColor: "{colors.ledger-indigo}"
    textColor: "{colors.sheet}"
    typography: "{typography.body-strong}"
    rounded: "{rounded.lg}"
    padding: "0 16px"
    height: "44px"
  button-primary-hover:
    backgroundColor: "{colors.ledger-indigo-ink}"
  button-secondary:
    backgroundColor: "{colors.sheet}"
    textColor: "{colors.charcoal}"
    typography: "{typography.body-strong}"
    rounded: "{rounded.lg}"
    padding: "0 16px"
    height: "44px"
  button-on-dark:
    backgroundColor: "{colors.sheet}"
    textColor: "{colors.ledger-indigo-ink}"
    typography: "{typography.body-strong}"
    rounded: "{rounded.lg}"
    padding: "0 16px"
    height: "44px"
  nav-bar:
    backgroundColor: "{colors.ledger-indigo-deep}"
    textColor: "{colors.ledger-indigo-glow}"
    height: "64px"
    padding: "0 32px"
  input:
    backgroundColor: "{colors.sheet}"
    textColor: "{colors.ink}"
    typography: "{typography.field}"
    rounded: "{rounded.lg}"
    padding: "0 14px"
    height: "48px"
  card:
    backgroundColor: "{colors.sheet}"
    textColor: "{colors.ink}"
    rounded: "{rounded.2xl}"
    padding: "24px"
  chip:
    backgroundColor: "{colors.wash}"
    textColor: "{colors.graphite}"
    typography: "{typography.label}"
    rounded: "{rounded.sm}"
    padding: "2px 8px"
  status-active:
    backgroundColor: "{colors.green-mist}"
    textColor: "{colors.tally-green}"
    typography: "{typography.label}"
    rounded: "{rounded.sm}"
    padding: "2px 8px"
---

# Design System: ScoreKeeper

## Overview

**Creative North Star: "The Game Night Ledger"**

ScoreKeeper looks like a well-kept record book that a whole table can read and trust. Surfaces are pale and ruled, numbers are plain and legible, and a single deep indigo gives the product its identity without competing with the scores. The tally-mark logo is the one piece of ornament; everything else earns its place by helping someone enter a round or read a result.

The voice is calm, crisp and friendly: confident enough to be a source of truth, warm enough to be used by family. Nothing here shouts. Colour is reserved for action (indigo), outcome (green for the winner, the best total and active status; red for penalties and errors) and the single highlight tone used for edit mode. Depth is soft: cards rest on hairline borders with a faint shadow, and only things that float (menus, the sign-in card) lift further.

It rejects the arcade and casino look: no neon, glow, gradients on text, gamified badges, confetti or mascots. It also rejects cold enterprise dashboards; rounded corners and generous spacing keep it approachable.

**Key Characteristics:**
- One brand hue (indigo) over a slate neutral ramp; semantic colours stay out of decoration.
- Two typefaces with clear jobs: Outfit for headings and the wordmark, Work Sans for everything read or typed.
- Soft lift: hairline border plus a faint shadow on cards, stronger shadow only for floating layers.
- Large, forgiving targets (44px minimum height) and visible keyboard focus everywhere.
- Icons are inline SVG line icons, never emoji.

## Colors

A cool, paper-and-ink palette: a deep indigo for identity and action, slate for everything else, and three quiet semantic tones.

### Primary
- **Ledger Indigo** (#4338ca): The action colour. Primary button fill, text links, focus-adjacent accents, selected states.
- **Ledger Indigo Ink** (#3730a3): Hover and pressed state for primary actions, and the label colour on white-on-dark buttons.
- **Ledger Indigo Deep** (#312e81): The navigation bar and the sign-in brand panel; the largest brand surface.
- **Ledger Indigo Focus** (#4f46e5): Focus rings, used at full strength on buttons and at 40% around fields.
- **Ledger Indigo Mist** (#eef2ff): Hover and selected tint on list rows and menu items.
- **Ledger Indigo Glow** (#e0e7ff): Link and label text on the deep indigo navigation.

### Neutral
- **Paper** (#f8fafc): The page background, table header fill and row hover.
- **Sheet** (#ffffff): Cards, tables, fields and menus.
- **Rule** (#e2e8f0): Hairline borders, dividers and table rules.
- **Wash** (#f1f5f9): Chip fill and quiet separation inside a card.
- **Field Edge** (#94a3b8): Form field borders, chosen to stay visible against white.
- **Pencil** (#64748b): Secondary and helper text, labels, table headers.
- **Graphite** (#475569): Chip text and supporting body copy.
- **Charcoal** (#334155): Body text in lists and secondary buttons.
- **Ink** (#0f172a): Headings and primary text.

### Semantic
- **Tally Green** (#15803d) on **Green Mist** (#dcfce7): Active or in-progress status, positive results, and the winner banner.
- **Penalty Red** (#dc2626) on **Red Mist** (#fef2f2): Errors, destructive actions and worst scores.
- **Marker Yellow** (#fefce8) with **Marker Ink** (#a16207): The edit-mode row.
- **Dealer Amber** (#fef3c7) with **Dealer Amber Ink** (#92400e): The dealer chip on a round.

### Named Rules
**The One Hue Rule.** Indigo is the only brand colour. A second accent hue is not added; new emphasis uses a slate tone or an existing semantic colour.

**The Meaning Rule.** Green, red and yellow always mean outcome, problem and edit-state; a winner is always green, never yellow. They are never used for decoration, and never carry meaning without text or an icon alongside.

## Typography

**Display and Brand Font:** Outfit (with ui-sans-serif, system-ui fallback). Geometric and friendly; gives headings and the wordmark their character.
**Body Font:** Work Sans (with ui-sans-serif, system-ui fallback). Clear at small sizes and in dense tables.

### Hierarchy
- **Display** (Outfit 600, 1.5rem rising to 1.875rem from the `sm` breakpoint, line-height 2rem to 2.25rem): Page titles (h1) only.
- **Headline** (Outfit 600, 1rem to 1.125rem, line-height 1.5rem to 1.75rem): Card and section headings (h2, h3).
- **Brand** (Outfit 700, 1.25rem, tracking -0.025em): The ScoreKeeper wordmark in the navbar and the sign-in panel.
- **Body** (Work Sans 400, 0.875rem, line-height 1.25rem): Default text in lists, tables and cards.
- **Body Strong** (Work Sans 600, 0.875rem): Buttons, row titles and emphasised values.
- **Field** (Work Sans 400, 1rem, line-height 1.5rem): Text typed into inputs; held at 1rem so mobile browsers do not zoom on focus.
- **Label** (Work Sans 600, 0.75rem, uppercase, tracking 0.05em): Table headers, group headings and chips.

### Named Rules
**The Sixteen Pixel Rule.** Anything the user types into is at least 1rem. Smaller text is for reading only.

**The Two Voices Rule.** Outfit is for naming things (titles, brand); Work Sans is for everything else. Do not set body text or numbers in Outfit.

## Layout

A single centred column on a pale page. The main container is at most 80rem wide (`max-w-7xl`) with 1rem, 1.5rem and 2rem side padding at the base, `sm` and `lg` breakpoints. Form and wizard pages narrow to 32rem, 42rem or 48rem (`max-w-lg`, `max-w-2xl`, `max-w-3xl`) so lines stay short.

Spacing follows a 4px base: 8px between related controls, 16px inside compact blocks, 24px inside cards, 32px between page sections. Pages are a vertical stack of a header row (title left, primary action right) and one or more cards.

Breakpoints: `sm` 640px (title size and spacing step up), `md` 768px (navigation switches from the menu button to inline links), `lg` 1024px (the sign-in page splits into two panels). Layouts are built mobile-first and must not scroll sideways at 375px; wide tables scroll inside their own card.

### Named Rules
**The No Sideways Page Rule.** The page never scrolls horizontally. Wide content scrolls inside its own container.

## Elevation & Depth

Softly lifted. Surfaces are separated first by a 1px Rule border and tonal contrast (white on Paper), then given a faint ambient shadow so cards feel set on the page rather than printed on it. Floating layers (menus) lift further, and the sign-in card is the one hero surface with a larger, tinted shadow.

### Shadow Vocabulary
- **Card rest** (`0 1px 2px 0 rgb(0 0 0 / 0.05)`): Cards and tables.
- **Navigation** (`0 4px 6px -1px rgb(0 0 0 / 0.1), 0 2px 4px -2px rgb(0 0 0 / 0.1)`): The sticky navbar.
- **Menu** (`0 10px 15px -3px rgb(0 0 0 / 0.1), 0 4px 6px -4px rgb(0 0 0 / 0.1)`): Dropdown menus and the skip link.
- **Sign-in card** (`0 20px 25px -5px rgb(226 232 240 / 0.6), 0 8px 10px -6px rgb(226 232 240 / 0.6)`): The login card only.

### Named Rules
**The Float Only Floats Rule.** Strong shadows belong to things that overlap other content. A static card never gets more than the Card rest shadow.

## Shapes

Generously rounded but not bubbly. Controls (buttons, fields, drop zones) use an 8px radius. Cards, tables and panels use 16px. Chips and status pills use 4px; avatars and round indicators are fully round. Borders are always 1px Rule or Field Edge, with a 2px border reserved for selectable option tiles and dashed drop zones.

## Components

### Buttons
Firm, easy to hit, and quiet until needed.
- **Primary:** Ledger Indigo fill, white 600-weight text, 8px radius, 44px minimum height, 16 to 24px horizontal padding. Hover darkens to Ledger Indigo Ink over 150ms. Keyboard focus adds a 2px Ledger Indigo Focus ring offset 2px.
- **Secondary:** White fill, 1px slate border, Charcoal text; hover darkens the border. Same size and focus ring as primary.
- **On dark:** White fill with Ledger Indigo Ink text, for the "New Game" action on the navigation bar; the focus ring is white.
- **Destructive:** Penalty Red fill with white text, same shape as primary.
- **Disabled:** Reduced opacity with a wait or not-allowed cursor; never colour alone.

### Chips and Status
Small rectangular labels (4px radius, Label type). Neutral chips use Wash fill and Graphite text for player names and game rules. Status uses Green Mist with Tally Green text for in progress, and Wash with Pencil text for complete.

### Cards and Tables
White, 16px radius, 1px Rule border, Card rest shadow, 24px padding (tables use full-bleed rows). Table headers sit on Paper with Label-style text; rows are separated by hairlines and highlight to Paper on hover. Tables wider than the card scroll inside it.

### Inputs and Fields
Visible label above (Body Strong, never placeholder-only), 48px field on mobile-safe 1rem text, white fill, 8px radius, 1px Field Edge border. Focus replaces the border with Ledger Indigo and adds a 2px Ledger Indigo Focus ring at 40% opacity. Errors appear in a Red Mist panel above the form with `role="alert"`; values are preserved after a failed submit. Passwords have a Show and Hide toggle.

### Navigation
A sticky Ledger Indigo Deep bar, 64px tall, with the tally logo and wordmark left and links right. Links are Ledger Indigo Glow text on a transparent fill, becoming a 10% white wash on hover and a 15% white wash with white text for the current section (`aria-current="page"`). Below 768px the links collapse into a menu button that opens a full-width panel. The Manage menu is a white 12px-radius dropdown with Label group headings; Escape closes menus and returns focus to the trigger.

### Score Entry (signature)
The core of the product. Each round is a table row. Score inputs are 80px wide, centred, 44px tall and numeric. The active row is white; a locked row is Paper with Pencil text; a row in edit mode is Marker Yellow with a yellow-toned input border. Icon-only controls (edit, save, cancel, complete round) are 44px square with accessible names; the complete-round check stays muted until every score in the row is filled, then turns Tally Green. The totals row sits on Paper with a heavier top rule, and the best total is shown in green.

## Do's and Don'ts

### Do:
- **Do** use Ledger Indigo (#4338ca) for every primary action and Ledger Indigo Deep (#312e81) for brand surfaces; keep one brand hue.
- **Do** keep every interactive control at least 44px tall and give each a visible keyboard focus ring.
- **Do** set typed input text at 1rem (16px) and label every field with visible text.
- **Do** use inline SVG line icons (1.75 stroke, `currentColor`) with an accessible name when they stand alone.
- **Do** use 16px radius for cards and 8px for controls, with a 1px Rule border before reaching for a shadow.
- **Do** make wide tables scroll inside their own card at narrow widths.
- **Do** announce errors with `role="alert"` and keep what the user typed.

### Don't:
- **Don't** use emoji as icons or status markers; use SVG.
- **Don't** add a second accent hue, gradients on text, glows, neon or casino and arcade effects.
- **Don't** use green, red or yellow as decoration, or let them carry meaning without a text or icon cue.
- **Don't** use text smaller than 0.75rem, or set body copy and numbers in Outfit.
- **Don't** give static cards more than the Card rest shadow; strong shadows are for floating layers.
- **Don't** remove focus outlines without a replacement ring.
- **Don't** let a page scroll sideways at 375px.
- **Don't** prefer green-600 for small text on white; use Tally Green (#15803d) for readable contrast.
