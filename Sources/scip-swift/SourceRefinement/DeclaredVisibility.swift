import IndexStoreDB
import SwiftSyntax

/// The visibility a declaration's source gives it, as SCIP's `Visibility` (scip-code/scip#532,
/// field 9).
///
/// It comes from the syntax because the index store has none to give: IndexStoreDB has properties
/// for access levels, but the Swift 6.4 compilers leave them unset.
struct DeclaredVisibility {
  /// The name as written, without backticks; nil at an accessor's own keyword (`get`, `set`).
  let name: String?
  /// The declaration's visibility, which its getter shares.
  let visibility: Scip_Visibility
  /// Its setter's, which `private(set)` and the like can narrow.
  let setterVisibility: Scip_Visibility

  /// The visibility of `symbol`, whose definition is anchored at this declaration.
  ///
  /// The compiler anchors what it synthesizes (a memberwise `init`, a property wrapper's `_name`)
  /// at the declaration it comes from. Such a symbol has another name and no access level in the
  /// source, so it is `.unspecifiedVisibility`.
  func visibility(of symbol: Symbol) -> Scip_Visibility {
    if let name {
      let unprefixed = symbol.name.split(separator: ":", maxSplits: 1)
      let isAccessor = symbol.name.hasPrefix("getter:") || symbol.name.hasPrefix("setter:")
      let symbolName = isAccessor ? unprefixed.last ?? "" : Substring(symbol.name)
      guard symbolName.prefix(while: { $0 != "(" }) == name else { return .unspecifiedVisibility }
    }
    return symbol.subKind == .accessorSetter ? setterVisibility : visibility
  }

  /// Every declaration of `tree` that has an access level, with the token the compiler anchors
  /// its definition at. Declarations inside function bodies, accessors and closures have none.
  static func declarations(in tree: SourceFileSyntax) -> [(anchor: TokenSyntax, DeclaredVisibility)] {
    declarations(in: Syntax(tree), inherited: .packagePrivate)
  }

  /// - Parameter inherited: the visibility of a declaration here that has no modifier: `internal`,
  ///   or the one an extension, a protocol or an enum passes to its members.
  private static func declarations(
    in node: Syntax, inherited: Scip_Visibility
  ) -> [(anchor: TokenSyntax, DeclaredVisibility)] {
    if node.is(CodeBlockSyntax.self) || node.is(ClosureExprSyntax.self)
      || node.is(AccessorBlockSyntax.self) || node.is(InitializerClauseSyntax.self)
    {
      return []
    }

    let modifiers = node.asProtocol(WithModifiersSyntax.self)?.modifiers
    let visibility = modifiers.flatMap { access(in: $0, forSetter: false) } ?? inherited
    let setter = modifiers.flatMap { access(in: $0, forSetter: true) } ?? visibility

    let own = anchors(of: node).map { anchor, name in
      (anchor, DeclaredVisibility(name: name, visibility: visibility, setterVisibility: setter))
    }
    // An enum's cases take its access, but its other members default to internal.
    let memberDefault: Scip_Visibility =
      if node.is(ExtensionDeclSyntax.self) || node.is(ProtocolDeclSyntax.self) {
        visibility
      } else if node.asProtocol(DeclGroupSyntax.self) != nil {
        .packagePrivate
      } else {
        inherited
      }
    let members = node.children(viewMode: .sourceAccurate).flatMap {
      declarations(in: $0, inherited: memberDefault)
    }
    guard node.is(EnumDeclSyntax.self) else { return own + members }
    return own + members.map { anchor, declared in
      guard anchor.parent?.is(EnumCaseElementSyntax.self) == true,
        enclosingEnum(of: anchor)?.id == node.id
      else { return (anchor, declared) }
      return (
        anchor,
        DeclaredVisibility(name: declared.name, visibility: visibility, setterVisibility: visibility)
      )
    }
  }

  private static func enclosingEnum(of token: TokenSyntax) -> Syntax? {
    sequence(first: Syntax(token), next: \.parent).first { $0.is(EnumDeclSyntax.self) }
  }

  /// The access level among `modifiers`: the setter's (`private(set)`) or the declaration's own.
  ///
  /// `package` is `.packagePrivate`, as `internal` is: SCIP's values describe access from outside
  /// the declaring package. `@_spi(…) public` is `.public`, since another package can import it.
  private static func access(
    in modifiers: DeclModifierListSyntax, forSetter: Bool
  ) -> Scip_Visibility? {
    modifiers.lazy
      .filter { ($0.detail?.detail.text == "set") == forSetter }
      .compactMap { modifier -> Scip_Visibility? in
        switch modifier.name.tokenKind {
        case .keyword(.open), .keyword(.public): .public
        case .keyword(.package), .keyword(.internal): .packagePrivate
        case .keyword(.fileprivate), .keyword(.private): .private
        default: nil
        }
      }
      .first
  }

  /// The tokens the compiler anchors `node`'s definitions at, with the name each declares. A
  /// `deinit` and an extension have no access level of their own, so they have none.
  private static func anchors(of node: Syntax) -> [(TokenSyntax, String?)] {
    if let initializer = node.as(InitializerDeclSyntax.self) {
      return [(initializer.initKeyword, "init")]
    }
    if let subscripted = node.as(SubscriptDeclSyntax.self) {
      return [(subscripted.subscriptKeyword, "subscript")]
        + accessors(of: subscripted.accessorBlock)
    }
    if let variable = node.as(VariableDeclSyntax.self) {
      return variable.bindings.flatMap { binding in
        identifiers(in: Syntax(binding.pattern)).map { ($0, $0.identifier?.name ?? $0.text) }
          + accessors(of: binding.accessorBlock)
      }
    }
    if let enumCase = node.as(EnumCaseDeclSyntax.self) {
      return enumCase.elements.map { ($0.name, $0.name.identifier?.name ?? $0.name.text) }
    }
    if node.is(OperatorDeclSyntax.self) || node.is(PrecedenceGroupDeclSyntax.self) { return [] }
    if let named = node.asProtocol(NamedDeclSyntax.self) {
      return [(named.name, named.name.identifier?.name ?? named.name.text)]
    }
    return []
  }

  private static func accessors(of block: AccessorBlockSyntax?) -> [(TokenSyntax, String?)] {
    switch block?.accessors {
    case .accessors(let accessors): accessors.map { ($0.accessorSpecifier, nil) }
    // A computed property with no `get`: its getter is anchored at the brace.
    case .getter: block.map { [($0.leftBrace, nil)] } ?? []
    case nil: []
    }
  }

  private static func identifiers(in pattern: Syntax) -> [TokenSyntax] {
    if let identifier = pattern.as(IdentifierPatternSyntax.self) { return [identifier.identifier] }
    return pattern.children(viewMode: .sourceAccurate).flatMap(identifiers)
  }
}
