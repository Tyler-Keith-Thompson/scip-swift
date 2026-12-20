import IndexStoreDB
import SwiftSyntax

/// What the source says about a declaration that the index store doesn't: its access level, its
/// text and where it ends.
///
/// IndexStoreDB has properties for access levels, but the Swift 6.4 compilers leave them unset.
struct SourceDeclaration {
  /// The name as written, without backticks.
  let name: String
  /// Its access level as SCIP's `Visibility` (scip-code/scip#532, field 9). A `deinit` has none.
  let visibility: Scip_Visibility
  /// The declaration as written, without comments, its body or an initial value, on one line.
  let signature: String
  /// Whether `signature` is of a variable whose type the source leaves to inference.
  let hasInferredType: Bool
  /// The UTF-8 offsets of the whole declaration, from its documentation to the end of its body.
  let extent: Range<Int>

  /// Whether `symbol`, whose definition is anchored at this declaration, is what it declares.
  ///
  /// The compiler anchors what it synthesizes (a memberwise `init`, a property wrapper's `_name`)
  /// at the declaration it comes from. Such a symbol has another name, and nothing in the source.
  func declares(_ symbol: Symbol) -> Bool {
    symbol.name.prefix { $0 != "(" } == name
  }

  /// Every declaration of `tree` but those inside function bodies, accessors and closures, with
  /// the token the compiler anchors its definition at.
  static func declarations(in tree: SourceFileSyntax) -> [(anchor: TokenSyntax, SourceDeclaration)] {
    declarations(in: Syntax(tree), inherited: .packagePrivate)
  }

  /// - Parameter inherited: the visibility of a declaration here that has no modifier: `internal`,
  ///   or the one an extension, a protocol or an enum passes to its members.
  private static func declarations(
    in node: Syntax, inherited: Scip_Visibility
  ) -> [(anchor: TokenSyntax, SourceDeclaration)] {
    if node.is(CodeBlockSyntax.self) || node.is(ClosureExprSyntax.self)
      || node.is(AccessorBlockSyntax.self) || node.is(InitializerClauseSyntax.self)
    {
      return []
    }

    let modifiers = node.asProtocol(WithModifiersSyntax.self)?.modifiers
    let visibility = modifiers.flatMap(access) ?? inherited
    let own = declared(by: node, visibility: visibility)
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
        SourceDeclaration(
          name: declared.name, visibility: visibility, signature: declared.signature,
          hasInferredType: false, extent: declared.extent)
      )
    }
  }

  private static func enclosingEnum(of token: TokenSyntax) -> Syntax? {
    sequence(first: Syntax(token), next: \.parent).first { $0.is(EnumDeclSyntax.self) }
  }

  /// The access level among `modifiers`, leaving out a setter's own (`private(set)`).
  ///
  /// `package` is `.packagePrivate`, as `internal` is: SCIP's values describe access from outside
  /// the declaring package. `@_spi(…) public` is `.public`, since another package can import it.
  private static func access(in modifiers: DeclModifierListSyntax) -> Scip_Visibility? {
    modifiers.lazy
      .filter { $0.detail == nil }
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

  /// What `node` itself declares, each with the token the compiler anchors its definition at. An
  /// extension declares nothing of its own.
  private static func declared(
    by node: Syntax, visibility: Scip_Visibility
  ) -> [(anchor: TokenSyntax, SourceDeclaration)] {
    func one(
      _ anchor: TokenSyntax, named name: String? = nil, visibility: Scip_Visibility = visibility,
      endingBefore body: (some SyntaxProtocol)?
    ) -> [(anchor: TokenSyntax, SourceDeclaration)] {
      let tokens = node.tokens(viewMode: .sourceAccurate)
        .prefix { $0.position < body?.position ?? node.endPosition }
      return [
        (
          anchor,
          SourceDeclaration(
            name: name ?? anchor.identifier?.name ?? anchor.text, visibility: visibility,
            signature: text(of: Array(tokens)), hasInferredType: false, extent: extent(of: node))
        )
      ]
    }
    let none: Syntax? = nil

    if let function = node.as(FunctionDeclSyntax.self) {
      return one(function.name, endingBefore: function.body)
    }
    if let initializer = node.as(InitializerDeclSyntax.self) {
      return one(initializer.initKeyword, named: "init", endingBefore: initializer.body)
    }
    if let deinitializer = node.as(DeinitializerDeclSyntax.self) {
      return one(
        deinitializer.deinitKeyword, named: "deinit", visibility: .unspecifiedVisibility,
        endingBefore: deinitializer.body)
    }
    if let subscripted = node.as(SubscriptDeclSyntax.self) {
      return one(
        subscripted.subscriptKeyword, named: "subscript",
        endingBefore: isRequirement(subscripted.accessorBlock) ? nil : subscripted.accessorBlock)
    }
    if let variable = node.as(VariableDeclSyntax.self) {
      return variables(variable, visibility: visibility)
    }
    if let enumCase = node.as(EnumCaseDeclSyntax.self) {
      return enumCase.elements.map { element in
        let modifiers = Array(enumCase.modifiers.tokens(viewMode: .sourceAccurate))
        let payload = element.parameterClause.map { Array($0.tokens(viewMode: .sourceAccurate)) }
        return (
          element.name,
          SourceDeclaration(
            name: element.name.identifier?.name ?? element.name.text, visibility: visibility,
            signature: text(of: modifiers + [enumCase.caseKeyword, element.name] + (payload ?? [])),
            hasInferredType: false,
            extent: extent(of: enumCase.elements.count == 1 ? node : Syntax(element)))
        )
      }
    }
    if let macro = node.as(MacroDeclSyntax.self) {
      return one(macro.name, endingBefore: macro.definition)
    }
    if node.is(OperatorDeclSyntax.self) || node.is(PrecedenceGroupDeclSyntax.self) { return [] }
    if let type = node.asProtocol(DeclGroupSyntax.self) as? any NamedDeclSyntax & DeclGroupSyntax {
      return one(type.name, endingBefore: type.memberBlock)
    }
    if let named = node.asProtocol(NamedDeclSyntax.self) {
      return one(named.name, endingBefore: none)
    }
    return []
  }

  private static func variables(
    _ variable: VariableDeclSyntax, visibility: Scip_Visibility
  ) -> [(anchor: TokenSyntax, SourceDeclaration)] {
    let introducer = [Syntax(variable.attributes), Syntax(variable.modifiers)]
      .flatMap { $0.tokens(viewMode: .sourceAccurate) } + [variable.bindingSpecifier]
    let bindings = Array(variable.bindings)
    return bindings.indices.flatMap { index in
      let binding = bindings[index]
      let names = identifiers(in: Syntax(binding.pattern))
      // In `var a, b: Int` both are an `Int`; `let (a, b): (Int, Int)` gives neither its own type.
      let type =
        names.count > 1
        ? nil
        : binding.typeAnnotation
          ?? (binding.initializer == nil
            ? bindings[index...].lazy.compactMap(\.typeAnnotation).first : nil)
      let requirement = isRequirement(binding.accessorBlock) ? binding.accessorBlock : nil
      let rest =
        (type.map { Array($0.tokens(viewMode: .sourceAccurate)) } ?? [])
        + (requirement.map { Array($0.tokens(viewMode: .sourceAccurate)) } ?? [])
      return names.map { name in
        (
          name,
          SourceDeclaration(
            name: name.identifier?.name ?? name.text, visibility: visibility,
            signature: text(of: introducer + [name] + rest), hasInferredType: type == nil,
            extent: extent(of: bindings.count == 1 ? Syntax(variable) : Syntax(binding)))
        )
      }
    }
  }

  /// Whether `block` lists a protocol requirement's accessors (`{ get set }`) and has no bodies.
  private static func isRequirement(_ block: AccessorBlockSyntax?) -> Bool {
    guard case .accessors(let accessors) = block?.accessors else { return false }
    return accessors.allSatisfy { $0.body == nil }
  }

  private static func identifiers(in pattern: Syntax) -> [TokenSyntax] {
    if let identifier = pattern.as(IdentifierPatternSyntax.self) { return [identifier.identifier] }
    return pattern.children(viewMode: .sourceAccurate).flatMap(identifiers)
  }

  /// `tokens` on one line: each comment and run of whitespace between two is a space, and there is
  /// none just inside parentheses or brackets, nor a comma before a closing one.
  private static func text(of tokens: [TokenSyntax]) -> String {
    var text = ""
    for (index, token) in tokens.enumerated() {
      let next = index + 1 < tokens.count ? tokens[index + 1] : nil
      let closesNext = next.map { [.rightParen, .rightSquare].contains($0.tokenKind) } ?? true
      if token.tokenKind == .comma, closesNext { continue }
      text += token.text
      guard let next, !closesNext, ![.leftParen, .leftSquare].contains(token.tokenKind) else {
        continue
      }
      if !token.trailingTrivia.isEmpty || !next.leadingTrivia.isEmpty { text += " " }
    }
    return text
  }

  private static func extent(of node: Syntax) -> Range<Int> {
    var start = node.position.utf8Offset
    for piece in node.leadingTrivia {
      switch piece {
      case .docLineComment, .docBlockComment:
        return start..<node.endPositionBeforeTrailingTrivia.utf8Offset
      default: start += piece.sourceLength.utf8Length
      }
    }
    return start..<node.endPositionBeforeTrailingTrivia.utf8Offset
  }
}
