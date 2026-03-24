# kacperkwapisz/tap

Homebrew tap for tools by [@kacperkwapisz](https://github.com/kacperkwapisz).

## Install

```bash
brew tap kacperkwapisz/tap
```

## Formulae

| Formula | Description |
|---------|-------------|
| `poke` | Go CLI for [poke.com](https://poke.com) — `login`, `logout`, `tunnel` |

## Usage

```bash
brew install kacperkwapisz/tap/poke

poke login
poke tunnel http://localhost:3000/mcp --name my-server
poke logout
```

> **Why a custom tap?** The name `poke` is already taken in homebrew-core by
> [GNU poke](https://jemarch.net/poke), a binary data editor. This tap installs
> the poke.com CLI under the same binary name without conflicting with core.
