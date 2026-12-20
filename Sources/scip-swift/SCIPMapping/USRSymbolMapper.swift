import IndexStoreDB

/// Requirement: SYM-03 — the frozen Phase-1 declaration-kind families (22 values, ported from
/// `swift/internal/symbol/scheme.go`) that drive canonical descriptor suffixes.
enum DeclKind {
  case module
  case `struct`
  case `class`
  case `enum`
  case `protocol`
  case typeAlias
  case `func`
  case method
  case `operator`
  case constructor
  case destructor
  case getter
  case setter
  case property
  case constant
  case variable
  case `subscript`
  case enumCase
  case protocolMethod
  case typeParameter
  case parameter
  case macro
}

/// Maps a parsed USR and the IndexStoreDB `Symbol` it came from onto the canonical symbol string.
///
/// The kind comes from the index store, and the module, containers and name from the USR. For a
/// USR that can't be read, or a kind with no descriptor, the caller writes the raw USR instead
/// and records it in `SymbolMappingDiagnostics`.
enum USRSymbolMapper {
  static func canonicalSymbolString(
    parsed: USRSymbolParser.ParsedUSR,
    symbol: Symbol,
    isSystemModule: Bool,
    toolchainVersion: String,
    overloadIndex: Int = 0
  ) -> String? {
    guard let identity = resolvedIdentity(parsed: parsed, symbol: symbol) else { return nil }
    return CanonicalSymbolFormatter.symbol(
      CanonicalSymbolFormatter.SymbolInput(
        module: parsed.module,
        isSystemModule: isSystemModule,
        swiftToolchainVersion: toolchainVersion,
        containerPath: parsed.containers,
        name: identity.name,
        kind: identity.kind,
        overloadIndex: overloadIndex
      ))
  }

  /// The declaration name and kind the canonical string is assembled from.
  static func resolvedIdentity(
    parsed: USRSymbolParser.ParsedUSR, symbol: Symbol
  ) -> (name: String, kind: DeclKind)? {
    guard let kind = declKind(for: symbol), let name = sourceName(parsed: parsed, symbol: symbol)
    else { return nil }
    if parsed.isTypeParameter { return (name, .typeParameter) }
    if parsed.isOperator, kind == .func || kind == .method { return (name, .operator) }
    return (name, kind)
  }

  /// The frozen kind families for store kinds the scheme defines; store kinds with no family
  /// (unknown, parameters whose own USR the parser does not expose, comments…) return nil and
  /// take the D-06 fallback.
  static func declKind(for symbol: Symbol) -> DeclKind? {
    switch symbol.subKind {
    case .swiftAccessorAddressor:
      return .getter
    case .accessorGetter:
      return .getter
    case .accessorSetter, .swiftAccessorWillSet, .swiftAccessorDidSet,
      .swiftAccessorMutableAddressor:
      return .setter
    case .swiftSubscript:
      return .subscript
    default:
      break
    }

    switch symbol.kind {
    case .module:
      return .module
    case .struct:
      return .struct
    case .class:
      return .class
    case .enum:
      return .enum
    case .protocol:
      return .protocol
    case .typealias:
      return .typeAlias
    case .extension:
      // Its USR names one of its members, not the extension.
      return nil
    case .function:
      return .func
    case .instanceMethod, .classMethod, .staticMethod:
      return .method
    case .conversionFunction:
      return .method
    case .constructor:
      return .constructor
    case .destructor:
      return .destructor
    case .instanceProperty, .classProperty, .staticProperty:
      return .property
    case .field:
      return .property
    case .variable:
      return .variable
    case .enumConstant:
      return .enumCase
    case .macro:
      return .macro
    case .union:
      return .struct
    case .unknown, .using, .commentTag, .namespace, .namespaceAlias, .parameter, .concept:
      return nil
    }
  }

  /// The name the canonical descriptor carries: the USR's, or the index store's up to its argument
  /// labels where the USR spells another (`show(_:animated:)` for the selector `show:animated:`).
  /// A setter's is `name=`.
  static func sourceName(parsed: USRSymbolParser.ParsedUSR, symbol: Symbol) -> String? {
    switch symbol.kind {
    case .constructor: return "init"
    case .destructor: return "deinit"
    default: break
    }
    let storeName = symbol.name.split(separator: ":", maxSplits: 1).last.flatMap { last in
      symbol.name.hasPrefix("getter:") || symbol.name.hasPrefix("setter:")
        ? last : Substring(symbol.name)
    }
    guard let name = parsed.name ?? storeName.map({ String($0.prefix { $0 != "(" }) }),
      !name.isEmpty
    else { return nil }
    switch symbol.subKind {
    case .accessorSetter, .swiftAccessorWillSet, .swiftAccessorDidSet,
      .swiftAccessorMutableAddressor:
      return "\(name)="
    default:
      return name
    }
  }
}

/// Requirement: SYM-03 / D-06 — per-run accounting of symbols emitted through the raw-USR
/// fallback, surfaced in diagnostics at build end. A class (not the stateless enum-namespace
/// mapper convention) because it accumulates state across the whole `build()` run, mirroring
/// `USRDemangler`'s memoization rationale.
///
/// Diagnostics discipline (ASVS V8): records code identifiers (USRs) only — never file paths
/// or user data — and caps the example list at five entries.
final class SymbolMappingDiagnostics {
  static let exampleLimit = 5

  private(set) var fallbackCount = 0
  private var fallbackExamples: [String] = []

  func recordFallback(usr: String) {
    fallbackCount += 1
    if fallbackExamples.count < Self.exampleLimit {
      fallbackExamples.append(usr)
    }
  }

  /// Human-readable summary, or nil when every symbol mapped canonically (silent success —
  /// ordinary runs print nothing).
  var summary: String? {
    guard fallbackCount > 0 else { return nil }
    let examples = fallbackExamples.joined(separator: ", ")
    return
      "\(fallbackCount) symbol(s) emitted via the raw-USR fallback (unparseable USRs); first \(Self.exampleLimit): \(examples)"
  }
}
