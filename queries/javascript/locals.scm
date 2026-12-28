; Copied from https://github.com/grammar-grove/tree-sitter-javascript (queries/locals.scm)
; at 3a837b6f3658ca3618f2022f8707e29739c91364. MIT license, see ../../LICENSE.

; Scopes
;-------

[
  (statement_block)
  (function_expression)
  (arrow_function)
  (function_declaration)
  (method_definition)
] @local.scope

; Definitions
;------------

(pattern/identifier) @local.definition

(variable_declarator
  name: (identifier) @local.definition)

; References
;------------

(identifier) @local.reference
