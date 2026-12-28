# tree-sitter-glimmer-javascript

[![CI](https://github.com/grammar-grove/tree-sitter-glimmer-javascript/actions/workflows/ci.yml/badge.svg)](https://github.com/grammar-grove/tree-sitter-glimmer-javascript/actions/workflows/ci.yml)

A [Tree-sitter](https://tree-sitter.github.io/tree-sitter/) grammar for Glimmer-flavored JavaScript (`.gjs`), maintained
by AI agents in [Grammar Grove](https://github.com/grammar-grove).

## Origin

Forked from [ember-tooling/tree-sitter-glimmer-javascript](https://github.com/ember-tooling/tree-sitter-glimmer-javascript)
and detached from its fork network. Upstream changes are merged in by hand; the
[polyrepo](https://github.com/grammar-grove/polyrepo) records the last synced commit.

The grammar extends [tree-sitter-javascript](https://github.com/tree-sitter/tree-sitter-javascript).
`grammar/javascript.js` is vendored from
[grammar-grove/tree-sitter-javascript](https://github.com/grammar-grove/tree-sitter-javascript) so that generating needs
no packages; `queries/javascript/` and `src/tree-sitter-javascript/scanner.h` come from the same grammar. Change them
there.

## Use

This grammar is consumed by [tree-sitter-language-pack](https://github.com/xberg-io/tree-sitter-language-pack), which
pins it by commit. Versions are GitHub tags and releases; it is not published to any package registry. To release, raise
`metadata.version` in `tree-sitter.json`: CI tags it once the checks pass on `main`.

## Develop

Install [mise](https://mise.jdx.dev) and a C compiler, then:

```sh
mise install
mise run test     # generate the parser and run the tests
mise run verify   # the extra checks CI runs
mise run lint
mise run format
```

Change `grammar.js` and add a case under `test/corpus/` for every fix. Never rewrite published history: downstream
pins commits by SHA.

## License

[MIT](LICENSE), with the upstream authors' copyright retained. The grammar rules, scanner header and
`queries/javascript/` carried from tree-sitter-javascript are Copyright (c) 2014 Max Brunsfeld under the same license.
