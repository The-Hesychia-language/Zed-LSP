# Hesychia for Zed

Colors `.hsy` files in [Zed](https://zed.dev), in the manner of Python: keywords, types, functions, strings (raw `r"..."` ones too), escapes such as `\n`, `\x41` and `\u{e9}`, what f-strings hold and their format (`{pi:.2f}`), numbers, comments. It knows the words that are keywords in one place only: `parallel for`, `select:`, `extend str:`, `comptime assert`, the `in` / `out` / `inout` / `clobber` of an `asm` block. `comptime` constants are colored as constants, `_` as a discard.

It also matches brackets, indents after a line ending with `:`, and lists functions, types and `extend` blocks in the outline.

There is no language server yet: Zed colors with the Tree-sitter grammar in `tree-sitter-hesychia`.

## Install

Clone this repository, then in Zed run `zed: install dev extension` and choose its folder.

## The grammar

`tree-sitter-hesychia` is made for editors, not for the compiler: it reads a file as words, strings and brackets, without blocks, so that a program being typed is colored however incomplete.

After a change to `grammar.js`:

```sh
cd tree-sitter-hesychia && tree-sitter generate
git commit -am "..." && git push
```

then set `rev` in `extension.toml` to that commit, and commit again: Zed builds the grammar from the commit named there.

To check a change, parse the compiler's test programs: none of them should give an `ERROR` node.

```sh
cd tree-sitter-hesychia
find ../../Hesychia/tests/run ../../Hesychia/stdlib -name '*.hsy' > /tmp/files.txt
tree-sitter parse -q --paths /tmp/files.txt
```
