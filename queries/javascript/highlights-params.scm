; Copied from https://github.com/grammar-grove/tree-sitter-javascript (queries/highlights-params.scm)
; at 3a837b6f3658ca3618f2022f8707e29739c91364. MIT license, see ../../LICENSE.

(formal_parameters
  [
    (identifier) @variable.parameter
    (array_pattern
      (identifier) @variable.parameter)
    (object_pattern
      [
        (pair_pattern value: (identifier) @variable.parameter)
        (shorthand_property_identifier_pattern) @variable.parameter
      ])
  ]
)
