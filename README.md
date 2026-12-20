# Homebrew tap for Takuri

[Takuri](https://github.com/DebanganThakuria/takuri) is a free, local-first novel writing studio.

```bash
brew install debanganthakuria/takuri/takuri
takuri
```

`takuri` opens the app in Chrome, Edge or another Chromium browser. `takuri --path` prints where the app file lives.

## Updating the formula

After a new release, set `url` and `sha256` in `Formula/takuri.rb` to the new `Takuri.html`:

```bash
shasum -a 256 Takuri.html
```
