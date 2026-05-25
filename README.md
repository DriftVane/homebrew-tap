# DriftVane Homebrew Tap

Homebrew formulae for DriftVane open source tools.

## Installation

```sh
brew tap DriftVane/tap
```

## Formulae

### wotw-verify

Customer-verifiable trust primitive for [wotw](https://github.com/DriftVane/wotw-verify)
Compliance Packs.

```sh
brew install DriftVane/tap/wotw-verify

# Confirm the install works
wotw-verify --version
wotw-verify --self-test
```

See https://github.com/DriftVane/wotw-verify for full documentation,
the verification protocol spec, and the cosign signing key.

---

Issues with formulae go to the upstream tool's repo. Issues with this
tap itself (formula bugs, install failures) can be filed here.
