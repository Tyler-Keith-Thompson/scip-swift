/// The tree of the symbol a mangled name stands for, which says what each part of the name is.
public enum SymbolTree {
    /// The entity `mangledName` names, such as a `.Function` node whose children are its context,
    /// name and type.
    ///
    /// - Parameter mangledName: a name with its `$s` or `_Tt` prefix.
    /// - Returns: nil for a name that can't be demangled.
    public static func entity(ofMangledName mangledName: String) -> Node? {
        guard let root = mangledName.demangleSymbolAsNode() else { return nil }
        guard root.kind == .Global || root.kind == .TypeMangling else { return root }
        return root.children.count == 1 ? root.children.first : nil
    }
}

extension Node {
    /// The source form of a type's tree, without module names (`[String: Int]?`), or nil when it
    /// can't be printed.
    public var typeText: String? {
        var options = DemangleOptions.simplifiedOptions
        options.insert(.synthesizeSugarOnTypes)
        options.remove(.qualifyEntities)
        var printer = NodePrinter(options: options, nesting: 0)
        guard let text = try? printer.printRoot(self), !text.isEmpty else { return nil }
        return text
    }
}
