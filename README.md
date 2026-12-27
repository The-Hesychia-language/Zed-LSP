# Hesychia for Zed

Colors `.hsy` files in [Zed](https://zed.dev), in the manner of Python: keywords, types, functions, strings (raw `r"..."` ones too), escapes such as `\n`, `\x41` and `\u{e9}`, what f-strings hold and their format (`{pi:.2f}`), numbers, comments. It knows the words that are keywords in one place only: `parallel for`, `select:`, `extend str:`, `comptime assert`, the `in` / `out` / `inout` / `clobber` of an `asm` block. `comptime` constants are colored as constants, `_` as a discard.

It also matches brackets, indents after a line ending with `:`, and lists functions, types and `extend` blocks in the outline.

## The language server

The extension starts `hsy lsp`, the language server built into the Hesychia compiler. With it, Zed shows:

- **errors and warnings** of the compiler as you type, with their hints;
- **quick fixes** of these errors, when the change their hint asks for removes them: `&v`, `v.copy()`, an import, a name misspelled;
- **hover**: the declaration of a function, method, type, field or enum case, with the comment written above it; the type of a variable; what a module or a built-in such as `print` or `vector.push` does;
- **go to definition**, the standard library included;
- **completion**: what a module exports after `fs.`, the fields and methods of a value after `p.` (also after a call, as in `s.strip().`), the cases of an enum after `Light.`, and the names known in the function elsewhere;
- **signature help**: the parameters of the call being typed, the one at the cursor marked;
- **find references** and **rename**, in the whole project; the other uses of the name at the cursor are marked in the file;
- **inlay hints**, once turned on (below): in the code, the types that are not written.

Each open file is checked as the root of its project, the other open files as they are in the editor. All of it goes on working while a line is being typed and the file does not compile.

## Install

1. Install Hesychia so that `hsy` is on the `PATH` (its `install.sh`).
2. Clone this repository, then in Zed run `zed: install dev extension` and choose its folder. Zed builds the extension with Rust, so Rust must be installed through `rustup`.

To use another `hsy`, set its path in Zed's `settings.json`:

```json
{ "lsp": { "hsy": { "binary": { "path": "/path/to/hsy" } } } }
```

Coloring comes from the Tree-sitter grammar in `tree-sitter-hesychia`, and works without `hsy`.

### Inlay hints

Zed hides them by default. In `settings.json`:

```json
{ "inlay_hints": { "enabled": true } }
```

`managed` code copies a value where `manual` would ask for it. To see these copies as well, as `.copy()`:

```json
{ "lsp": { "hsy": { "initialization_options": { "inlayHints": { "copies": true } } } } }
```

## File icon

The extension gives `.hsy` files the Hesychia monkey in the project panel and the tabs. Zed takes file icons from one icon theme at a time, so choose it with `icon theme selector: toggle`, or in `settings.json`:

```json
{ "icon_theme": { "mode": "system", "light": "Hesychia Light", "dark": "Hesychia Dark" } }
```

The theme only knows `.hsy`; every other file and folder keeps the icon of Zed's default theme. The icons are `icons/hsy-dark.svg` and `icons/hsy-light.svg`.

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
