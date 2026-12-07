# Blinklabs-io Cardano

## How do I install these formulae?

`brew install blinklabs-io/cardano/<formula>`

Or `brew tap blinklabs-io/cardano` and then `brew install <formula>`.

Or, in a [`brew bundle`](https://github.com/Homebrew/homebrew-bundle) `Brewfile`:

```ruby
tap "blinklabs-io/cardano"
brew "<formula>"
```

## Formulae

| Formula | Installs |
| --- | --- |
| `bursa` | The [Bursa](https://github.com/blinklabs-io/bursa) Cardano command-line wallet |
| `cardano-up` | [cardano-up](https://github.com/blinklabs-io/cardano-up) |
| `dingo` | The [Dingo](https://github.com/blinklabs-io/dingo) Cardano node |

For example, `brew install blinklabs-io/cardano/bursa`.

## Updating a formula

Formulae build from the upstream release source tarball. Each formula pins the
release `url`, its `sha256`, and the short commit of the release tag as
`CommitHash` in the `ldflags`, since a release tarball carries no git metadata.

`cardano-up` and `dingo` releases open a pull request here that updates these
three fields automatically. `bursa` is updated by hand: change `url` to the new
release tag, `sha256` to that tarball's checksum, and `CommitHash` to the tag's
short commit, then open a pull request. The test-bot workflow builds and tests
every formula change.

## Documentation

`brew help`, `man brew` or check [Homebrew's documentation](https://docs.brew.sh).
