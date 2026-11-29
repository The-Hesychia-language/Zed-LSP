; Later patterns win over earlier ones.

(identifier) @variable

; `PascalCase` names are types, `CAPITALS` are constants.
((identifier) @type
  (#match? @type "^[A-Z][A-Za-z0-9]*$"))

((identifier) @constant
  (#match? @constant "^[A-Z][A-Z0-9_]+$"))

((identifier) @type.builtin
  (#any-of? @type.builtin
    "i8" "i16" "i32" "i64" "i128" "u8" "u16" "u32" "u64" "u128" "size" "offset" "f32" "f64"
    "bool" "char" "str" "ptr" "array" "vector" "dict" "set" "heap" "shared" "SIMD"
    "thread" "sender" "receiver" "atomic" "mutex" "scope" "Optional" "Self"))

; `_` discards a value.
((identifier) @variable.special
  (#eq? @variable.special "_"))

(field name: (identifier) @property)

(call function: (identifier) @function)
(method_call name: (identifier) @function.method)

; Conversions and constructors: `i64(x)`, `Point(1, 2)`.
(call function: (identifier) @type
  (#match? @type "^[A-Z][A-Za-z0-9]*$"))

(call function: (identifier) @type.builtin
  (#any-of? @type.builtin
    "i8" "i16" "i32" "i64" "i128" "u8" "u16" "u32" "u64" "u128" "size" "offset" "f32" "f64"
    "bool" "char" "str" "vector" "dict" "set" "shared" "atomic" "mutex" "ptr"))

(call function: (identifier) @function.builtin
  (#any-of? @function.builtin
    "print" "input" "len" "byte_len" "range" "allocate" "deallocate" "spawn" "channel" "scope"
    "panic" "min" "max" "sum" "size_of" "align_of" "empty" "doc" "fields" "field"
    "embed" "embed_bytes" "source" "file_name" "line" "program_source" "program_files"))

(function_definition keyword: _ @keyword name: (identifier) @function.definition)
(type_definition keyword: _ @keyword name: (identifier) @type)
(extension keyword: _ @keyword)

(decorator "@" @attribute name: (identifier) @attribute)

(keyword) @keyword
(parallel) @keyword
(select) @keyword

; `T: type`, the parameter of a `comptime fn`.
((keyword) @type.builtin
  (#eq? @type.builtin "type"))

; `comptime N: i64 = 5` and `comptime assert(...)`.
((keyword) @_comptime
  .
  (identifier) @constant
  (#eq? @_comptime "comptime"))

((keyword) @_comptime
  .
  (call function: (identifier) @keyword)
  (#eq? @_comptime "comptime")
  (#eq? @keyword "assert"))

; `asm(inout("rax") sum, in("rcx") b, clobber("rdx"))`.
((keyword) @_asm
  .
  (parenthesized
    (call function: (identifier) @keyword
      (#any-of? @keyword "out" "inout" "clobber")))
  (#eq? @_asm "asm"))

(self) @variable.special
(boolean) @boolean
(none) @constant.builtin

(integer) @number
(float) @number

(string) @string
(raw_string) @string
(char) @string
(format_string) @string
(escape) @string.escape
(brace) @string.escape
(interpolation) @embedded
(interpolation "{" @punctuation.special ":"? @punctuation.special "}" @punctuation.special)
(format_spec) @string.special

(comment) @comment

(operator) @operator

["(" ")" "[" "]" "{" "}"] @punctuation.bracket
["," ":" "." "..."] @punctuation.delimiter
