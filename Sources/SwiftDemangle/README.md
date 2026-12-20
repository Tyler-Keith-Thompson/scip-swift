# SwiftDemangle

A copy of `Sources/SwiftDemangle` from
[oozoofrog/SwiftDemangle](https://github.com/oozoofrog/SwiftDemangle) at `e7b93d672cedf41380ef0a417f512983316ea9f0`
(6.4.3), under the Apache License 2.0 in `LICENSE`.

Changes:

- `SymbolTree.swift` makes the demangled tree public.
- `Node/StandardType.swift` reads `Sch`, the substitution for `TaskExecutor`.
- `Punycode/Punycode.swift` writes the UTF-8 lead byte of a character above U+FFFF as `F0`.
