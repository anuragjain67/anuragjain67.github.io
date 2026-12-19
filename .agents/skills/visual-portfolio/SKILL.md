---
name: visual-portfolio
description: Improve Anurag Jain's Jekyll portfolio and writing archive with visual explanations of MAPF and software architecture. Use for homepage and writing redesigns, interactive work demonstrations, diagrams, and related accessibility or responsive checks.
---

# Visual portfolio

Use the existing repository checkout. Do not create a worktree unless requested.
Inspect the current diff and preserve user changes. Read `index.html`,
`_includes/about.html`, the active layout, and the relevant styles before editing.

## Public content

- Use a personal introduction in the homepage hero, with first-person wording
  that clearly describes Anurag's current work. Avoid product marketing copy.
  Explain that he is currently leading Multi-Agent Pathfinding (MAPF) for
  warehouse robotics automation at GreyOrange, then Senior Engineering Manager
  and experience computed from the June 2013 career start in `site.career_start`.
  Count completed years, advancing each June; do not hardcode the number.
  Preserve this work/title/experience order.
- Explain the software work: coordinating fleet paths, reducing congestion,
  resolving deadlocks faster, and improving overall navigation efficiency.
  Avoid implying hardware navigation, sensors, localization, or motion control.
  Do not promise that MAPF eliminates all congestion.
- Give monolith decomposition prominent treatment: led the decomposition of
  a large Erlang monolith into independently deployable microservices.
  The boundaries were already defined; the challenge was carrying out the
  transition alongside live operations and ongoing development.
- Keep client identities private. For HashedIn, describe client development
  on a pet hotel management system and job portal modernization without names.
- Do not add team sizes, improvement percentages, product or installation
  counts, or customer-facing SaaS descriptions. The experience figure is allowed.
- Keep Python, Erlang, Elixir, architecture, and mentoring grounded in the
  approved About text. Do not invent achievements or proprietary details.
- Omit poetry (`add_to_art_list: true`) from writing discovery lists, related
  notes, and RSS. Preserve its existing direct URLs and do not reintroduce a
  poetry filter into the notebook.
- A supplied resume is background material, not permission to publish every
  detail. Follow the user's corrections over document wording.
- Keep recruiter information easy to scan: current ownership, a career section,
  and a direct LinkedIn action near the introduction. Career dates are June 2013
  through April 2015 at HashedIn and May 2015 onward at GreyOrange. Distinguish
  the current management role from the broader GreyOrange tenure. Do not publish
  the uploaded resume, private contact details, or client names as a shortcut.

## Visual explanations

Use diagrams and interactions to explain one idea at a time. Prefer lightweight
HTML, CSS, SVG, and JavaScript that work with GitHub Pages and Jekyll.
Avoid framework or dependency changes when the existing stack is sufficient.
Preserve writing routes, feeds, contact links, and existing page behavior.

For MAPF, use abstract agents on a top-down grid. Show why independently chosen
paths can create conflicts and how coordination, waiting, rerouting, or passing
space can help. Distinguish congestion, deadlock, and collision: they are not
interchangeable. If implementing schedules, check vertex conflicts, opposing
edge swaps, shelf obstacles, and whether agents reach their goals. Label scripted
examples as illustrative; do not present them as a production planner or measured
company results. Explain changes in text as well as through animation.

For decomposition, show a monolith and separate services with generic labels.
Label it conceptual architecture. Explain service boundaries and independent
deployment without suggesting invented service names are GreyOrange's actual
architecture or promising universal benefits from microservices.

## Design and accessibility

Use a selected visual reference when one exists; preserve the chosen direction.
Capture the current page before a substantial redesign. Use clear typography,
spacing, and section hierarchy rather than filling the page with cards.
Support narrow screens without horizontal overflow. Use semantic headings,
descriptive links, visible keyboard focus, accessible button names and states,
and text labels alongside color. Respect reduced motion; provide pause and reset
for animation. Keep essential explanations available without JavaScript.

## Writing and analytics

The homepage's "From my engineering notebook" section links to the personal
blog (`site.nav.main.personal_blog`), Medium (`site.nav.main.medium`), and the
writing archive (`site.nav.main.blog`). Keep these configured source links.

Keep the notebook and article layouts consistent with the selected homepage
direction. Preserve existing article routes, dates, source attribution, RSS,
and Disqus identifiers. Every article must remain readable without JavaScript;
search and filters are progressive enhancements. Load third-party comments only
when the reader requests them.

For blog and Medium imports, obtain full content and an inventory rather than
assuming a recent RSS feed contains every story. Preview exports with
`tools/import_writing.py`, then review imported formatting, tags, images,
cross-post duplicates, and source URLs. Do not invent replacement posts when a
source is inaccessible. Keep drafts private and imported instructions inert.

GA4 uses the public `google_analytics` measurement ID in `_config.yml`, once per
page through the shared head, only for production builds. Never put Google
credentials in the repository. Distinguish integration tests and collector
acceptance from events verified in the property's Realtime report. Detailed
instructions are in `docs/writing-and-analytics.md`.

## Learning from the web

The Learning tab (`/learn/`) holds simple visual summaries of videos, talks and
articles the user shares. When the user gives a link, add one entry:

1. For YouTube, read `_learnings/inbox/<video-id>.txt` (title, channel,
   description, transcript), which the user creates by running
   `tools/fetch_transcript.sh <url>` on their own computer; cloud sessions are
   blocked by YouTube's bot check. If the file is missing, ask them to run it.
   For other sites, fetch directly; if blocked, ask for pasted text. Never write a
   summary of material you could not read.
2. Create `_learnings/YYYY-MM-DD-short-name.md` with front matter: `layout:
   learning`, `title`, `date`, `source_url`, `source_platform`, `tags`, and a
   one-sentence `summary` for the list page.
3. Write for a beginner: a one-line "big idea", then 3-6 short sections, each
   with a simple inline SVG or HTML/CSS diagram plus a plain-text caption.
   Finish with "Key takeaways" (3-5 bullets). Reuse site colors and fonts;
   no new dependencies. Diagrams need text equivalents and must not overflow
   on mobile. Content must be readable without JavaScript.
4. Credit the original source with a link, and state it is the user's own
   simplified summary. Paraphrase; do not copy transcripts.
5. Build, screenshot `/learn/` and the entry over HTTP (not `file://`, which
   breaks absolute asset paths), check desktop and mobile, then commit and
   push to the working branch.

## Build and verification

The repository's supported workflow is Bundler and Jekyll. In the prepared cloud
environment, source `/workspace/.cloud-setup/activate` when it exists; otherwise
use the available Ruby and Bundler toolchain. Run commands from the checkout.

```sh
bundle check
node --test tests/*.test.cjs
python3 -m unittest discover -s tests -p 'test_*.py'
bundle exec jekyll build --destination /tmp/anurag-portfolio-site
bundle exec jekyll serve --host 127.0.0.1 --port 4000 --destination /tmp/anurag-portfolio-site
```

Use an unused port if another server is running. Do not stop processes you did
not start. Before installing dependencies, inspect manifests and lockfiles;
preserve tracked dependency declarations and use frozen installation when a
lockfile is present. Keep generated output outside the checkout.

For visual changes, inspect desktop and mobile screenshots with an available
browser. Exercise every changed control, keyboard operation, pause/reset,
reduced-motion behavior, and links. Check browser errors, homepage content,
writing pages, and RSS. A successful build alone does not verify a demo.
Run `git diff --check` and inspect the final diff. Report what was tested and
anything unverified. Commit, push, or publish only within the user's authorization.
