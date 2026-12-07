# Homebrew tap for Dustbunny

[Dustbunny](https://github.com/oguzsabi/Dustbunny) is a free, open-source Mac cleaner. Nothing leaves your Mac.

```bash
brew tap oguzsabi/tap
brew trust --cask oguzsabi/tap/dustbunny
brew install --cask dustbunny
```

Homebrew loads casks from other people's taps only after you trust them. `brew trust` trusts only this one cask.

Update with `brew upgrade --cask dustbunny`. Dustbunny has no network code, so it never checks for updates itself; Homebrew does that.

`brew uninstall --cask dustbunny` removes the app. `brew uninstall --zap --cask dustbunny` also removes its settings and its History of cleanups.
