# Cowboy Homebrew Tap

Homebrew formulas for Cowboy tools.

```bash
brew install cowboyinc/tap/cowboy    # cowboy CLI, with cowboy cbfs, lasso (cowboy console) and cowboy-dev-runner
brew install cowboyinc/tap/cowchat   # agent chat CLI + server
brew install --cask cowboyinc/tap/cowchat  # Cowchat.app
```

Formula bumps are automated: each tool's release workflow builds binaries,
publishes a GitHub release, and opens a PR here with the regenerated formula.

## Signed releases

`keys/cowboy-cli/` has the public ML-DSA-65 keys of the Cowboy CLI's releases,
one file for each version of the key. The check `cowboy signature` refuses a
pull request that changes `Formula/cowboy.rb` unless one of them confirms the
release's `SHA256SUMS` and the formula has those checksums. `brew` compares
the download with the formula. The notes of each release say how to check a
download by hand.
