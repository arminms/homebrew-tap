[![brew test-bot](https://github.com/arminms/homebrew-tap/actions/workflows/tests.yml/badge.svg)](https://github.com/arminms/homebrew-tap/actions/workflows/tests.yml)

# Armin Sobhani Tap
Tap for Homebrew maintained by Armin Sobhani.

## How do I install packages?

`brew install arminms/tap/<package>`

You can also run `brew tap arminms/tap` and then install by name.
If a formula and a cask share a name, use `brew install --cask` to select the cask.

Or, in a `brew bundle` `Brewfile`:

```ruby
tap "arminms/tap"
brew "<formula>"
cask "<cask>"
```

## Documentation

`brew help`, `man brew` or check [Homebrew's documentation](https://docs.brew.sh).
