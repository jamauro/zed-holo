; Tag delimiters (highlighted like HTML tag delimiters)
[
  "<"
  "</"
  ">"
  "/>"
] @punctuation.bracket.html

; Plain text content. Captured explicitly so that, inside a `~HOLO` sigil, it
; overrides the string color Elixir paints across the whole sigil body —
; otherwise text like `Cancel` in `<button>Cancel</button>` shows up green.
(text) @text
(raw_directive_text) @text

; HTML element tags
(tag_name) @tag

; Capitalized component tags, e.g. <Foo.Bar> (highlighted like Elixir modules)
(component_name) @type

; Attributes
(attribute_name) @attribute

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
