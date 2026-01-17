# Homebrew Tap for Nexus CLI

This tap hosts the Homebrew formula for the Nexus CLI, built from the npm
package `@intent-systems/nexus`.

## Install

```bash
brew tap Napageneral/nexus
brew install nexus
```

## Update the formula

After publishing a new npm release, generate the formula from the main repo:

```bash
NEXUS_BREW_TAP_DIR=/path/to/homebrew-nexus \
  npm run release:brew -- --package @intent-systems/nexus --formula nexus
```

Then commit and push this repo.
