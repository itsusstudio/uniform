---
layout: page
title: Empty state
summary: "What a list shows before it has anything in it."
section: Components
permalink: /components/empty/
---

An empty state fills a list's card until the first record exists. It says what the list will hold and gives the one action that adds to it.

## Example

<section class="u-card">
  <div class="u-empty">
    <%= render "icon", name: "ticket", small: false %>
    <hgroup>
      <h2>Track every job that comes in</h2>
      <p>Add the client, the piece and the work needed. Each job shows up here with its status and due date.</p>
    </hgroup>
    <div class="u-actions">
      <a class="u-btn u-btn-primary" href="#">New job</a>
      <a href="#">How jobs work</a>
    </div>
  </div>
</section>

## Code

```html
<section class="u-card">
  <div class="u-empty">
    <svg class="u-icon" aria-hidden="true">…</svg>
    <hgroup>
      <h2>Track every job that comes in</h2>
      <p>Add the client, the piece and the work needed. Each job shows up here with its status and due date.</p>
    </hgroup>
    <div class="u-actions">
      <a class="u-btn u-btn-primary" href="/jobs/new">New job</a>
      <a href="/help/jobs">How jobs work</a>
    </div>
  </div>
</section>
```

## Parts

<%= render "classes", classes_page: "/components/empty/" %>

## Rules

Only before the first record
: Show an empty state when the list has never had anything in it. When a search or filter matches nothing, say so in a plain `u-card-content` with a way to clear the filters.

Hide what has nothing to act on
: Leave out search, filters and view tabs until there's a record to find.

One action
: Give the action that adds the first record, plus at most one link to learn more. The page header drops its own add button while the empty state shows.

The list's own icon
: Use the icon the navigation shows for the list, so the empty state and the menu item match.
