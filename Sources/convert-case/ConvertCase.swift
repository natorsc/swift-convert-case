// The Swift Programming Language
// https://docs.swift.org/swift-book
//
// Swift Argument Parser
// https://swiftpackageindex.com/apple/swift-argument-parser/documentation

import ArgumentParser

enum CaseType: String, ExpressibleByArgument, CaseIterable {
    case camel, lower, pascal, title, upper
}

@main
struct ConvertCase: ParsableCommand {
    @Option(name: .long, help: "Tipo de conversão: upper, lower, title, camel, pascal")
    var type: CaseType = .upper

    @Argument(help: "Texto a ser convertido")
    var text: String

    mutating func run() throws {

        let selected = type

        switch selected {
        case .upper:
            print(text.uppercased())

        case .lower:
            print(text.lowercased())

        case .title:
            print(toTitleCase(text))

        case .camel:
            print(toCamelCase(text))

        case .pascal:
            print(toPascalCase(text))
        }
    }

}
