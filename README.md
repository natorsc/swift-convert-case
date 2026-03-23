# Convert case

Uma ferramenta de linha de comando escrita com a [linguagem de programação Swift](https://www.swift.org) para converter textos entre diferentes formatos de capitalização.

---

## ✨ Funcionalidades

- Conversão para **MAIÚSCULAS** (`upper`). Todas as palavras ficam em maiúsculo.
- Conversão para **minúsculas** (`lower`). Todas as palavras ficam em minúsculo.
- Conversão para **Title Case** (`title`). Cada palavra começa com letra maiúscula.
- Conversão para **camelCase** (`camel`). Sem espaços, primeira palavra em minúsculo.
- Conversão para **PascalCase** (`pascal`). Sem espaços, todas as palavras capitalizadas.

## 🛠️ Uso

```bash
USAGE: convert-case [--type <type>] <text>

ARGUMENTS:
  <text>            Texto a ser convertido

OPTIONS:
  --type <type>     Tipo de conversão: upper, lower, title, camel, pascal (padrão: upper)
  -h, --help        Exibe esta mensagem de ajuda
```

### Exemplos

```bash
# MAIÚSCULAS (padrão)
convert-case "hello world"
# → HELLO WORLD

# minúsculas
convert-case --type lower "HELLO WORLD"
# → hello world

# Title Case
convert-case --type title "hello world"
# → Hello World

# camelCase
convert-case --type camel "hello world"
# → helloWorld

# PascalCase
convert-case --type pascal "hello world"
# → HelloWorld
```

## 🚀 Instalação

### Compilando

#### 📦 Requisitos

- Swift `6.0+` instalado no Linux, macOS ou Microsoft Windows.
- [Swift Argument Parser](https://swiftpackageindex.com/apple/swift-argument-parser/documentation).

Clone o repositório e compile com o Swift Package Manager:

```bash
git clone https://github.com/natorsc/convert-case.git
cd convert-case
swift build -c release
```

O binário estará disponível em:

```bash
.build/release/convert-case
```

#### Opcional

Copie o binário para um diretório que esteja no `PATH` do seu sistema operacional.

Exemplo:

```bash
cp .build/release/convert-case ~/.local/bin/convert-case
```

Caso o diretório não esteja no `PATH` dos sistema operacional edite o arquivo `nano ~/.zshrc` ou `nano ~/.bashrc` e adicione:

```bash
export PATH="$HOME/.local/bin:$PATH"
```

Aplique as mudanças:

```bash
source ~/.zshrc
```

Ou:

```bash
source ~/.bashrc
```

> No Microsoft Windows salve o arquivo executário e alguma pasta e adicione no `PATH` do sistema com o aplicativo **Environment Variables** (Variáveis de Ambiente).

---

## 📝 Licença

Este projeto está licenciado sob a [MIT License](LICENSE).
