# 3030 Labs Homebrew Tap

Homebrew formulae for 3030 Labs open source tools.

## Installation

```sh
brew tap 3030-Labs/tap
```

## Formulae

### wotw-verify

Customer-verifiable trust primitive for [wotw](https://github.com/3030-Labs/wotw-verify)
Compliance Packs.

```sh
brew install 3030-Labs/tap/wotw-verify

# Confirm the install works
wotw-verify --version
wotw-verify --self-test
```

See https://github.com/3030-Labs/wotw-verify for full documentation,
the verification protocol spec, and the cosign signing key.

---

Issues with formulae go to the upstream tool's repo. Issues with this
tap itself (formula bugs, install failures) can be filed here.
