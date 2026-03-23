func words(_ input: String) -> [String] {
    input.lowercased().split(separator: " ").map { String($0) }
}

func toTitleCase(_ input: String) -> String {
    words(input)
        .map { $0.capitalized }
        .joined(separator: " ")
}

func toCamelCase(_ input: String) -> String {
    let w = words(input)
    guard let first = w.first else { return "" }
    return ([first] + w.dropFirst().map { $0.capitalized }).joined()
}

func toPascalCase(_ input: String) -> String {
    words(input)
        .map { $0.capitalized }
        .joined()
}
