; `{...}` expressions, and the conditions of `{%if ...}` / `{%for ...}`
; blocks, are Elixir.
((expression_content) @injection.content
  (#set! injection.language "elixir"))

; <script> bodies are JavaScript.
(script_element
  (raw_text) @injection.content
  (#set! injection.language "javascript"))

; <style> bodies are CSS.
(style_element
  (raw_text) @injection.content
  (#set! injection.language "css"))

; style="..." attribute values are CSS.
(attribute
  (attribute_name) @_name
  (quoted_attribute_value
    (attribute_value) @injection.content)
  (#eq? @_name "style")
  (#set! injection.language "css"))

; HTML comment contents.
((comment) @injection.content
  (#set! injection.language "comment"))
