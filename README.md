# Release Integrity CLI

A read-only audit of who can merge, publish and deploy. `release-integrity collect` reads a repo's
release settings and workflow files from GitHub, using GET requests only, into a bundle file on
your machine. It sends GitHub the repos you name, and npm, PyPI and RubyGems the package names your
public repos give. The bundle stays on your machine until you send it.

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

**Can it change anything?** No. It only reads: its HTTP client refuses any request that isn't a
read, so it can't write to GitHub even with a token that could. Use a read-only token anyway. The
link `collect` gives you fills in read permissions only.

**Can it read my GitHub secrets?** No. GitHub's API never returns a secret's value, to any token.
`collect` records secret names, so we can see which jobs can reach which credentials. It drops
variable values and webhook secrets too.

**What does it send, and where?** GitHub gets the reads for the repos you name, under your token.
npm, PyPI and RubyGems get the names of the packages your public repos' manifests give, and the
versions to look up, with no token or cookie, to see who published each version and how. A name
that only a private repo gives stays on your machine unless you pass `--registries`, and
`--no-registries` sends none. The summary lists every name sent. Every request carries a generic
User-Agent, with no name or email.

**What if a file in my repo has a secret in it?** It's redacted before anything is written.
`collect` reads your workflows, the scripts and actions they run (actions in other repos at the
version you pin), and release-related config (package manifests, Dockerfiles, CI, deploy and agent
config), not the rest of your code. Before writing, it replaces whatever
[betterleaks](https://github.com/betterleaks/betterleaks)' rules recognise as a credential
(hundreds of provider tokens, private keys, passwords in connection strings) and the literal value
of any setting named like a secret, such as `password` or `API_KEY`. References like
`${{ secrets.NPM_TOKEN }}` or `$NPM_TOKEN` stay, since they show where a secret is used without
revealing it. For each value it removes, it records the rule that matched and the line, never the
value, so we can tell you where a secret is committed without seeing it. Files that are usually
secrets, like `.env`, private keys and certificates, are never read, only listed by name. Redaction
works from patterns, so a secret in an unusual format could get through. If you know of one, rotate
it.

**Where does the result go?** Into one file on your machine that only you can read. The bundle isn't
sent anywhere. `release-integrity show FILE` prints its summary again, with the file and line of
every value it redacted, and `release-integrity show --inventory FILE` lists the settings and files
it holds, without their values or contents. Look it over, then send it to us yourself.

**Where is my token kept?** If you set `GH_TOKEN`, nowhere. If you paste one and say yes, in your
system keychain (macOS Keychain, Windows Credential Manager or the Linux Secret Service), never in a
file. `release-integrity logout` removes it. Other programs running as you can read keychain items,
so keep the token read-only and short-lived: the link sets 7 days.

**Is this binary really yours?** Check the archive with the `gh attestation verify` command under
Install. How it's built, below, says what that proves.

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
