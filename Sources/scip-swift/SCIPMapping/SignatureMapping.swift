import IndexStoreDB

/// The signature of a symbol the source doesn't declare, such as a memberwise `init`: its kind's
/// keyword and the index store's name for it, which has argument labels but no types.
///
/// A symbol the source declares has that declaration as its signature (`SourceDeclaration`).
enum SignatureMapping {
  static func signature(for symbol: Symbol) -> Scip_Signature? {
    guard let prefix = declarationPrefix(for: symbol) else { return nil }
    var sig = Scip_Signature()
    sig.language = "swift"
    // An initializer's name is already its keyword: `init(total:)`.
    sig.text = symbol.kind == .constructor ? symbol.name : "\(prefix) \(symbol.name)"
    return sig
  }

  private static func declarationPrefix(for symbol: Symbol) -> String? {
    switch symbol.kind {
    case .instanceMethod, .function, .classMethod, .staticMethod:
      return symbol.kind == .classMethod || symbol.kind == .staticMethod ? "static func" : "func"
    case .instanceProperty, .classProperty, .staticProperty, .variable:
      return symbol.kind == .classProperty || symbol.kind == .staticProperty ? "static var" : "var"
    case .field:
      return "let"
    case .class:
      return "class"
    case .struct:
      return "struct"
    case .enum:
      return "enum"
    case .protocol:
      return "protocol"
    case .extension:
      return "extension"
    case .typealias:
      return "typealias"
    case .constructor:
      return "init"
    case .parameter, .module, .unknown, .using, .commentTag, .namespaceAlias,
         .concept, .conversionFunction, .destructor, .enumConstant, .macro,
         .namespace, .union:
      return nil
    }
  }
}
