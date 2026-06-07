# HOLO for Zed

Syntax highlighting for the [Hologram](https://hologram.page) framework's HOLO
template language in [Zed](https://zed.dev) — a port of the official
[VS Code extension](https://marketplace.visualstudio.com/items?itemName=bartblast.hologram).

Highlights HOLO in both contexts:

- **`.holo` files** — standalone templates.
- **`~HOLO` sigils** in `.ex` files — inline templates (requires a one-line
  addition to the Elixir extension; see below).

It covers the full HOLO syntax: HTML tags, capitalized component tags
(`<Foo.Bar>`), `{…}` Elixir expressions, `{%if …}` / `{%for …}` / `{%raw}`
block directives, `$event` attributes, embedded `<script>`/`<style>`, comments,
entities, and `\{` escapes. Elixir inside expressions, JavaScript inside
`<script>`, and CSS inside `<style>` are highlighted via language injection,
so you'll want the **Elixir** extension installed too.

## Install (local / dev)

This is not yet published to the Zed extension registry, so install it as a dev
extension:

1. Make sure the grammar repo exists at the path referenced in
   `extension.toml` (`[grammars.holo].repository`). By default that's a local
   `file://` path to `tree-sitter-holo`.
2. In Zed: open the command palette (`cmd-shift-p`) → **zed: install dev
   extension** → select this `zed-holo` directory.
3. Open a `.holo` file. Highlighting should appear immediately.

To iterate on the grammar: commit your `tree-sitter-holo` changes, update
`rev` in `extension.toml` to the new commit SHA, then run **zed: reload
extensions** (or reinstall the dev extension).

## `~HOLO` sigils in `.ex` files

Sigil injection is owned by the **Elixir** language, so a separate extension
can't add it on its own. Add this rule to the Elixir extension's
`languages/elixir/injections.scm` (it mirrors the existing `~H`/HEEx rule):

```scheme
; Hologram HOLO template sigil
((sigil
  (sigil_name) @_sigil_name
  (quoted_content) @injection.content)
  (#eq? @_sigil_name "HOLO")
  (#set! injection.language "holo"))
```

On macOS the installed copy lives at:

```
~/Library/Application Support/Zed/extensions/installed/elixir/languages/elixir/injections.scm
```

Patching it there works immediately (restart Zed), but **Zed may overwrite it
when the Elixir extension updates**. The durable fix is to upstream the rule to
[zed-extensions/elixir](https://github.com/zed-extensions/elixir) — the same
place the HEEx sigil rule lives.

## Publishing

Before publishing to the registry, push `tree-sitter-holo` to GitHub and change
`[grammars.holo]` in `extension.toml` from the `file://` path to the public
repository URL with a tagged commit `rev`.

## Known limitations (v1)

- Tags are parsed "flat" (start/end tags aren't paired), which keeps
  highlighting robust during editing but means no tag-based folding yet.
- `{…}` expressions inside `<script>`/`<style>` bodies are treated as part of
  the JS/CSS (not separately injected as Elixir).
