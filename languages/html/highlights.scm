(tag_name) @tag
(doctype) @tag.doctype
(attribute_name) @attribute
[
  "\""
  "'"
  (attribute_value)
] @string
(comment) @comment
"=" @punctuation.delimiter.html
[
  "<"
  ">"
  "<!"
  "</"
  "/>"
] @punctuation.bracket.html

; Go template syntax highlighting
; This will highlight Go template syntax within text nodes

; Go template delimiters
((text) @punctuation.bracket.go
  (#match? @punctuation.bracket.go "\\{\\{|\\}\\}"))

; Go template variables: {{ .Variable }} or {{ $variable }}
((text) @variable
  (#match? @variable "\\{\\{\\s*[.$][a-zA-Z0-9_]+"))

; Go template control flow keywords
((text) @keyword.control
  (#match? @keyword.control "\\{\\{\\s*(if|else|end|range|with|define|block|template)"))

; Go template functions
((text) @function
  (#match? @function "\\{\\{\\s*(printf|println|html|js|urlquery|index|len|and|or|not|eq|ne|lt|le|gt|ge)"))

; Go template pipeline operator
((text) @operator
  (#match? @operator "\\|"))

; Go template comments
((text) @comment
  (#match? @comment "\\{\\{/\\*.*\\*/\\}\\}"))

; Go template actions and method calls
((text) @function.method
  (#match? @function.method "\\.\\s*[a-zA-Z][a-zA-Z0-9_]*"))
