# homebrew-logi

Homebrew tap for [`logi-cli`](https://rubygems.org/gems/logi-cli) — the official CLI for **[logi](https://1pass.dev) / [Dcode](https://dcode-labs.com)**.

## Install

```bash
brew install dcode-co/logi/logi
```

Verify:

```bash
logi --version    # logi-cli 0.1.0
logi login        # browser-based sign-in
```

## How this tap works

`brew install dcode-co/logi/logi` resolves to this repo's `Formula/logi.rb`, which downloads the published `logi-cli` gem from RubyGems.org, installs it into a sandboxed Homebrew prefix, and shims the `logi` executable into `/opt/homebrew/bin/logi`. This avoids polluting your system or `rbenv`/`asdf` gem path.

## Update workflow

Each new `logi-cli` release on RubyGems requires a Formula bump:

1. `gem build logi-cli-X.Y.Z.gem` and `gem push` (from the [logi monorepo](https://github.com/seunghan91/logi))
2. `shasum -a 256 logi-cli-X.Y.Z.gem`
3. Update `url` + `sha256` + `version` in `Formula/logi.rb`
4. Commit + push to this tap

A future GitHub Actions workflow will automate steps 2–4 on every new tag.

## Links

- Gem: https://rubygems.org/gems/logi-cli
- Source: https://github.com/seunghan91/logi/tree/main/cli
- Dcode: https://dcode-labs.com

## License

The Formula is MIT-licensed; the `logi-cli` gem it ships is also MIT.
