; Tag delimiters (highlighted like HTML tag delimiters)
[
  "<"
  "</"
  ">"
  "/>"
] @punctuation.bracket.html

; Plain text content. Captured as @embedded so that, inside a `~HOLO` sigil, it
; overrides the string color Elixir paints across the whole sigil body —
; otherwise text like `Cancel` in `<button>Cancel</button>` shows up green.
; @embedded must be a *defined* color in the theme (an undefined capture is
; transparent and lets the underlying string color through).
(text) @embedded
(raw_directive_text) @embedded

; HTML element tags
(tag_name) @tag

; Capitalized component tags, e.g. <Foo.Bar>. Given a dedicated @tag.component
; capture so the color is independent of Elixir module/type highlighting. Set
; its color via the "tag.component" key in your theme / theme_overrides.
(component_name) @tag.component

; Attribute (prop) names. Mapped to a dedicated @tag.attribute capture (not
; @attribute) so they don't collide with `@assign` references inside `{...}`,
; which Elixir colors @attribute. Set its color via the "tag.attribute" key in
; your theme / theme_overrides; nothing else uses it.
(attribute_name) @tag.attribute

; Event attributes, e.g. $click
(event_attribute
  "$" @keyword
  (event_name) @attribute)

"=" @punctuation.delimiter.html

; Attribute values / strings
[
  "\""
  "'"
  (attribute_value)
] @string

(entity) @string.special
(escape) @string.escape

; Comments and doctype
(comment) @comment
(doctype
  (doctype_keyword) @keyword)

; Expression braces, e.g. {@name}
(expression
  [
    "{"
    "}"
  ] @punctuation.bracket)

; Block directive keywords:
;   {%if ...}  {%for ...}  {%else}  {/if}  {/for}  {%raw}  {/raw}
[
  (directive_start)
  (directive_end)
  (else_directive)
  (if_end)
  (for_end)
] @keyword
