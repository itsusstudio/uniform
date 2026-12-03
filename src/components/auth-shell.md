---
layout: page
title: Auth shell
summary: "The frame around every sign-in and sign-up screen."
section: Page frame
permalink: /components/auth-shell/
---

The auth shell holds the screens people see before they're signed in: the app's
name, one column for the form, and the terms and privacy links. Every studio app
uses the same one, so only the name changes.

From 1024px wide an ink poster fills the left two thirds with a short blurb at
hero size at the bottom, and the form takes the right third, where the eye
lands, centred between the name and the footer. On a tablet a plain ink band
fills the left third and the name and the form sit on white in the right two
thirds, with no blurb. On a phone there's no ink and the form hangs below the
name, so the keyboard never pushes it out of view.

## Example

<div class="frame frame-desktop" style="height: 560px">
<%= render "screen", title: "Auth shell on a wide screen", html: render("examples/pattern_auth_sign_in", id: "auth-shell-demo", tag: "div") %>
</div>

<div class="flex flex-wrap items-center gap-2 items-start gap-6 frame-phones">
<div class="frame frame-phone" style="height: 640px">
<%= render "screen", title: "Auth shell on a phone", html: render("examples/pattern_auth_sign_in", id: "auth-shell-phone", tag: "div") %>
</div>
</div>

## Code

```html
<%= inline_partial("examples/pattern_auth_sign_in", id: "sign-in", tag: "main") %>
```

A `u-auth-shell` holds these parts, in order:

Wordmark
: The app name in a `u-auth-shell-wordmark` [`u-wordmark`](/components/wordmark/), linked to the app's home page. It shows from 1024px, at the top of the form's column, where the header's name is hidden.

Poster art
: Optional: a `<div class="u-auth-shell-poster">` holding the app's own art, usually one SVG that fills it. From 640px it fills the ink, behind the blurb, cropped at the edges; on a phone it's hidden. It takes the on-ink text colour, so strokes and fills in `currentColor` read on the ink. Keep it quiet: thin lines at low opacity, never a picture that competes with the form.

Header
: The app name in [`u-wordmark`](/components/wordmark/), then a `<p class="text-hero font-headline">` with the app's blurb. From 1024px the header is the ink poster on the left two thirds, with only the blurb, at the bottom. In dark mode the ink lifts to the paper grey, so it still reads as a panel beside the dark page. The form column never narrows below 480px, so the form keeps its full 384px at 1024px. On a tablet the name stays on white above the form and the left third is plain ink; on a phone only the name shows.

Main
: The screen itself, centred in its column from 640px, with its parts 24px apart and each up to 384px wide. Put one heading, one form and the links under it straight inside. Paragraphs in a row sit 8px apart, as one group of notes.

Language
: Optional, first in the shell: a `<form class="u-auth-shell-language">` holding a [language select](/components/language-select/). From 1024px it sits at the top right of the form's column, across from the name. On a tablet it sits at the top of the ink third, in white on the ink; on a phone, with no ink, it's the far end of the header.

Footer
: Optional. The terms and privacy links in small grey type, at the bottom of the form's side.

The shell fills the screen's height. The [Auth](/patterns/auth/) pattern shows every
screen that goes in it.

## Rules

Only the name, the blurb and the art change
: Every app uses the same shell. Its own name in its own [wordmark](/components/wordmark/) voice, its blurb and its optional poster art are the only differences.

The poster holds a two-line blurb
: One plain sentence about what the app does, two lines at most, over quiet art if the app has some. No feature list, screenshot or testimonial. People came to sign in.

One left edge for the form
: The heading, the fields, the button and the footer all start on the same edge.
