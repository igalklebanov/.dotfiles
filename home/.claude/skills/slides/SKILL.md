---
name: slides
description: The user's rules for slides, made with Slidev. Use before creating or changing a slide deck, talk or presentation, instead of other slide tools, unless the user names another format, like PowerPoint or Google Slides.
---

# Slides

Read `~/.claude/voice.md` before writing, and write in my voice. It goes for the slides and the presenter notes.

If there's a house template or theme, it wins.

## Slidev

Slidev ships its own agent skill, for the exact version that's installed. After installing, read `node_modules/@slidev/cli/skills/slidev/SKILL.md` for the syntax and the commands. Don't write it from memory.

A new deck gets its own folder, with exact versions of `@slidev/cli`, `@slidev/export`, `playwright-chromium` and a theme.

## Intro

The first slide has the talk's title and who I am:

- My GitHub avatar, `https://github.com/igalklebanov.png?size=400`. Download it into `public/`, so it works offline.
- My name, and my GitHub bio: `gh api users/igalklebanov --jq .bio`.
- A link to [igal.dev](https://igal.dev). There's more about me there, if the talk needs it.

Don't mention where I work unless I ask.

## Look

Minimal. A plain light background, one font, big left-aligned titles, lots of empty space. Color only where it means something, like in a chart. No decorations, gradients or stock images.

## Content

- One point per slide, and the title says it.
- Few words on the slide. What I'd say out loud goes in the presenter notes.
- Code is real, short and highlighted. If it doesn't fit, show less of it, not smaller.

## Before you're done

Export to PNG, look at every slide, and fix what's cut off or hard to read. Use the installed Chrome, so there's no browser to download:

```bash
npx slidev export --format png --output shots --executable-path '/Applications/Google Chrome.app/Contents/MacOS/Google Chrome'
```

Then give me the command that starts it. Don't open it or host it without asking.
