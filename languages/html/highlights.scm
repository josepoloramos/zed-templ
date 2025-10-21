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

; Leaf-specific syntax highlighting
; This will highlight Leaf syntax within text nodes

; Leaf variables: #(variable.property)
((text) @variable
  (#match? @variable "#\\([^)]+\\)"))

; Leaf control flow tags
((text) @keyword.control
  (#match? @keyword.control "#(if|elseif|else|endif|for|in|endfor)"))

; Leaf template tags
((text) @keyword
  (#match? @keyword "#(extend|endextend|export|import|embed|count)"))

; Leaf function tags
((text) @function
  (#match? @function "#(lowercased|uppercased|capitalized|contains|date|unsafeHTML)"))

; Leaf comments: #//
((text) @comment
  (#match? @comment "#//.*"))
