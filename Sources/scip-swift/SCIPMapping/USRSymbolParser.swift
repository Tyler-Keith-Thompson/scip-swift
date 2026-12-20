import SwiftDemangle

/// What a USR says about the declaration it names: the module that declares it, the types and
/// functions around it, and its name.
///
/// A Swift USR (`s:`) is a mangled name, which `SwiftDemangle` reads. A Clang USR (`c:`) names an
/// Objective-C or C declaration, or a Swift one that Objective-C can see (`@objc`, or a class that
/// inherits from `NSObject`).
enum USRSymbolParser {
  struct ParsedUSR {
    /// The module that declares the symbol. For a member of an extension it is the extension's
    /// module, since two modules can each add a member of one name to one type.
    let module: String
    /// What encloses the symbol, outermost first. A member that another module's extension adds
    /// to a type has that type's module first: `Swift/String#` for an extension of `String`.
    let containers: [CanonicalSymbolFormatter.Container]
    /// The symbol's own name, or nil when only the index store's name for it is the Swift one, as
    /// for an Objective-C method.
    let name: String?
    /// Whether the symbol is an operator.
    var isOperator = false
    /// Whether the symbol is a generic parameter.
    var isTypeParameter = false
  }

  /// The module Swift gives C and Objective-C declarations, whose USRs don't name their own.
  static let clangModule = "__C"

  /// - Returns: nil for a USR that names no declaration or that can't be read.
  static func parse(_ usr: String) -> ParsedUSR? {
    if usr.hasPrefix("s:") { return swiftDeclaration(mangledName: "$s" + usr.dropFirst(2)) }
    if usr.hasPrefix("c:") { return clangDeclaration(usr.dropFirst(2)) }
    return nil
  }

  /// The type of the variable or property `usr` names, as Swift writes it (`[String: Int]`).
  static func variableType(_ usr: String) -> String? {
    guard usr.hasPrefix("s:"),
      var entity = SymbolTree.entity(ofMangledName: "$s" + usr.dropFirst(2))
    else { return nil }
    if entity.kind == .Static, let variable = entity.children.first { entity = variable }
    return entity.kind == .Variable
      ? entity.children.last { $0.kind == .Type }?.typeText : nil
  }

  // MARK: - Swift

  private static func swiftDeclaration(mangledName: String) -> ParsedUSR? {
    SymbolTree.entity(ofMangledName: mangledName).flatMap(declaration)
  }

  private static func declaration(_ entity: Node) -> ParsedUSR? {
    switch entity.kind {
    case .Static, .Getter, .Setter, .ModifyAccessor, .ReadAccessor,
      .WillSet, .DidSet, .UnsafeAddressor, .UnsafeMutableAddressor, .Type,
      .TypeMangling, .MaterializeForSet, .InitAccessor:
      return entity.children.first.flatMap(declaration)
    case .Module:
      return ParsedUSR(module: entity.text, containers: [], name: entity.text)
    case .Constructor, .Allocator, .Destructor, .Deallocator, .IsolatedDeallocator:
      guard let context = entity.children.first.flatMap(context) else { return nil }
      let isInitializer = entity.kind == .Constructor || entity.kind == .Allocator
      return ParsedUSR(
        module: context.module, containers: context.containers,
        name: isInitializer ? "init" : "deinit")
    case .Subscript:
      guard let context = entity.children.first.flatMap(context) else { return nil }
      return ParsedUSR(module: context.module, containers: context.containers, name: "subscript")
    default:
      guard entity.children.count >= 2, let context = context(entity.children[0]),
        let name = name(entity.children[1])
      else { return nil }
      return ParsedUSR(
        module: context.module, containers: context.containers, name: name,
        isOperator: [.InfixOperator, .PrefixOperator, .PostfixOperator]
          .contains(entity.children[1].kind),
        isTypeParameter: entity.kind == .GenericTypeParamDecl)
    }
  }

  private typealias Context = (module: String, containers: [CanonicalSymbolFormatter.Container])

  /// The module and containers of what `node`, a declaration's context, encloses.
  private static func context(_ node: Node) -> Context? {
    switch node.kind {
    case .Module:
      return (node.text, [])
    case .Extension:
      guard node.children.count >= 2, let extended = context(node.children[1]) else { return nil }
      let module = node.children[0].text
      guard extended.module != module else { return extended }
      return (module, [.init(name: extended.module, kind: .module)] + extended.containers)
    case .Structure, .Class, .Enum, .Protocol, .TypeAlias, .OtherNominalType, .Function,
      .Variable, .Subscript, .Constructor, .Allocator, .Destructor, .Deallocator, .Macro:
      guard let parsed = declaration(node), let name = parsed.name else { return nil }
      return (parsed.module, parsed.containers + [.init(name: name, kind: containerKind(node.kind))])
    default:
      // A wrapper (`Static`, `BoundGenericClass`, `Type`) or a scope without a name, such as a
      // closure, whose first child is what encloses it.
      return node.children.first.flatMap(context)
    }
  }

  private static func containerKind(_ kind: Node.Kind) -> DeclKind {
    switch kind {
    case .Structure, .OtherNominalType: .struct
    case .Class: .class
    case .Enum: .enum
    case .Protocol: .protocol
    case .TypeAlias: .typeAlias
    case .Variable: .variable
    case .Macro: .macro
    default: .func
    }
  }

  private static func name(_ node: Node) -> String? {
    switch node.kind {
    case .Identifier, .InfixOperator, .PrefixOperator, .PostfixOperator:
      node.text.isEmpty ? nil : node.text
    // `private` declarations and ones inside a function carry a discriminator before their name.
    case .PrivateDeclName, .LocalDeclName, .RelatedEntityDeclName: node.children.last.flatMap(name)
    default: nil
    }
  }

  // MARK: - Clang

  /// `@M@Module`, `objc(cs)Class(im)selector:`, `@M@Module@E@Enum@Case`, `@F@function` and the like.
  private static func clangDeclaration(_ usr: Substring) -> ParsedUSR? {
    var rest = usr
    var module = clangModule
    var typeModule = clangModule
    if rest.hasPrefix("@M@") {
      module = String(takeField(&rest, dropping: 3))
      guard !module.isEmpty else { return nil }
      typeModule = module
      if rest.isEmpty { return ParsedUSR(module: module, containers: [], name: module) }
    } else if rest.hasPrefix("@CM@") {
      // A category's module, then its class's when that is another: `@CM@Views@@objc(cs)UIView`
      // extends a class of no named module.
      module = String(takeField(&rest, dropping: 4))
      typeModule = module
      if rest.hasPrefix("@") {
        rest = rest.dropFirst()
        typeModule = clangModule
      } else if !rest.hasPrefix("objc(") {
        typeModule = String(takeField(&rest, dropping: 0))
      }
    }

    let outer: [CanonicalSymbolFormatter.Container] =
      typeModule == module ? [] : [.init(name: typeModule, kind: .module)]
    if rest.hasPrefix("objc(") {
      return objectiveCDeclaration(rest, module: module, outer: outer)
    }
    return cDeclaration(rest, module: module, outer: outer)
  }

  /// The text up to the next `@`, which is taken off `rest` with it.
  private static func takeField(_ rest: inout Substring, dropping count: Int) -> Substring {
    rest = rest.dropFirst(count)
    let field = rest.prefix { $0 != "@" }
    rest = rest.dropFirst(field.count + 1)
    return field
  }

  private static func objectiveCDeclaration(
    _ usr: Substring, module: String, outer: [CanonicalSymbolFormatter.Container]
  ) -> ParsedUSR? {
    let isProtocol = usr.hasPrefix("objc(pl)")
    guard let close = usr.firstIndex(of: ")") else { return nil }
    let afterKind = usr[usr.index(after: close)...]
    let runtimeName = afterKind.prefix { $0 != "(" && $0 != "@" }
    guard !runtimeName.isEmpty else { return nil }

    // A nested or private Swift class has its mangled name in the Objective-C runtime.
    let type: ParsedUSR? =
      runtimeName.hasPrefix("_Tt")
      ? SymbolTree.entity(ofMangledName: String(runtimeName)).flatMap(declaration)
      : ParsedUSR(module: module, containers: [], name: String(runtimeName))
    guard let type, let typeName = type.name else { return nil }
    let containers = outer + type.containers
    guard afterKind.endIndex != runtimeName.endIndex, afterKind[runtimeName.endIndex] == "(" else {
      return ParsedUSR(module: module, containers: containers, name: typeName)
    }
    return ParsedUSR(
      module: module,
      containers: containers + [.init(name: typeName, kind: isProtocol ? .protocol : .class)],
      name: nil)
  }

  /// `@E@Enum`, `@E@Enum@Case`, `@S@Struct@FI@field`, `@F@function`, `@macro@NAME`, `@variable`.
  private static func cDeclaration(
    _ usr: Substring, module: String, outer: [CanonicalSymbolFormatter.Container]
  ) -> ParsedUSR? {
    let fields = usr.split(separator: "@")
    let types: [Substring: DeclKind] = [
      "E": .enum, "S": .struct, "SA": .struct, "U": .struct, "UA": .struct,
    ]
    guard let first = fields.first else { return nil }
    if fields.count >= 2, let kind = types[first] {
      let type = String(fields[1])
      guard fields.count > 2 else {
        return ParsedUSR(module: module, containers: outer, name: type)
      }
      return ParsedUSR(
        module: module, containers: outer + [.init(name: type, kind: kind)], name: nil)
    }
    return ParsedUSR(module: module, containers: outer, name: nil)
  }
}
