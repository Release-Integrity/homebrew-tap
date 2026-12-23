# Release Integrity CLI

A read-only audit of who can merge, publish and deploy. `release-integrity collect` reads a repo's
release settings and workflow files from GitHub, using GET requests only, into a bundle file on
your machine. It sends GitHub the repos you name, and npm, PyPI and RubyGems the package names your
public repos give. The bundle stays on your machine until you send it.
[releaseintegrity.com](https://releaseintegrity.com) says what it checks and has the early-access
form.

## Install

With Homebrew, on macOS or Linux:

```bash
brew install release-integrity/tap/release-integrity
```

To upgrade, refresh the tap first: `brew update && brew upgrade release-integrity`.

Or download the archive for your platform from
[Releases](https://github.com/release-integrity/homebrew-tap/releases/latest). Use `curl` or `gh`,
not a browser: macOS blocks an unsigned binary a browser downloaded.

```bash
curl -fsSLO https://github.com/release-integrity/homebrew-tap/releases/latest/download/release-integrity_darwin_arm64.tar.gz
gh attestation verify release-integrity_darwin_arm64.tar.gz --repo release-integrity/homebrew-tap \
  --signer-workflow Release-Integrity/homebrew-tap/.github/workflows/release.yml \
  --source-ref refs/heads/main
tar -xzf release-integrity_darwin_arm64.tar.gz
```

There's a `.tar.gz` for `darwin` and `linux` on `amd64` and `arm64`, and a `.zip` for `windows` on
`amd64`.

## Use

```bash
release-integrity collect OWNER/REPO...
release-integrity help
```

With no token set, `collect` links to GitHub's token page with a read-only token filled in, and
offers to keep the token in your keychain. `release-integrity help` lists the permissions.

## What it can and can't do

[What the CLI reads, sends and keeps](https://releaseintegrity.com/cli) answers whether it can
change anything or read your secrets, what it sends where, what it redacts, and where it keeps
your token.

## How it's built

The source is private. A maintainer runs [`release.yml`](.github/workflows/release.yml) from `main`
with a version tagged in the source, then approves the run. It gets a one-hour, read-only token for
the source from a GitHub App that trusts only this workflow on `main`, so there's no stored key. It
stops unless the tag's commit is on the source's `main` and passed the source's CI. It builds each
platform with Go, attests every archive and publishes the release. Actions are pinned by SHA and
limited to GitHub's own. `gh attestation verify` checks an archive was built by that workflow on
`main`. Every PR runs [`formula.yml`](.github/workflows/formula.yml) from `main`, the one workflow
an Actions policy lets use `pull_request_target`. When the PR changes the formula, it verifies each
archive in the release the formula names that way and fails unless the formula is exactly what
`scripts/formula.sh` writes for them. `--signer-workflow` is case-sensitive, so keep the org's
`Release-Integrity` capitals. From v0.2.1 releases are immutable: once published, a release's files
and tag can't change, and `gh release verify v0.2.1 --repo release-integrity/homebrew-tap` checks
them against GitHub's record.
