# Release updates

[Update formulae](https://github.com/nijaru/homebrew-tap/actions/workflows/update-formula.yml) checks public releases at :17 and :47 UTC each hour. Run it manually on `main` to check immediately. Only this tap's built-in `GITHUB_TOKEN` needs contents write access. No publisher token or dispatch hook is required.

`update.py` checks the latest stable `vX.Y.Z` release of each listed repository. For a newer version it downloads every archive, checks binaries against GitHub's asset SHA-256 digests, and computes the hash of any source archive from the version tag. Source archives have no independent release digest. It syntax-checks changed formulae with Ruby before writing them. It never runs downloaded code.

A missing asset or mismatch leaves that formula unchanged and fails the run after publishing other completed updates. If a release is still uploading, the next run retries. For persistent failures, check the release layout and digests before adjusting the formula. Same-version replacements require manual review.

Run `python3 -B -m unittest` offline or `python3 -B update.py --verify` with `gh`, `curl`, and GitHub access to compare all managed formulae against current releases without writing. Scheduled workflows may be disabled after 60 days of repository inactivity; re-enable them in Actions.

## Add a formula

Create `Formula/<repo>.rb` using `Formula/stop.rb` as an example. Set one explicit version and interpolate `#{version}` in each GitHub release URL. Follow each URL immediately with a `sha256` at the same indentation. For source builds use `https://github.com/nijaru/<repo>/archive/refs/tags/v#{version}.tar.gz`.

Add the repository name to `FORMULAE` in `update.py`, verify the hashes, and test the install with Homebrew. Casks and other release layouts need separate support.
