# Bytecode Verification and Contributing

Every pull request touching vanilla `.nss` sources or `#include` headers must reproduce the exact retail `.ncs` SHA-256 digest from the matching game archive. Successful compilation, identical runtime behavior, and equal file sizes do not establish parity. [[`AGENTS.md`](https://github.com/kolto-labs/kotor-decompiled-scripts/blob/main/AGENTS.md), [`docs/bytecode-validation.md`](https://github.com/kolto-labs/kotor-decompiled-scripts/blob/main/docs/bytecode-validation.md)]

## CI workflows (on `main`)

Two GitHub Actions workflows guard every PR, merge group, and push to `main`:

1. **NWScript style** ([`.github/workflows/nwscript-style.yml`](https://github.com/kolto-labs/kotor-decompiled-scripts/blob/main/.github/workflows/nwscript-style.yml)): enforces `.editorconfig` rules (`blank-at-eol`, `cr-at-eol`, no `space-before-tab`) across changed `*.nss` files.
2. **Vanilla bytecode** ([`.github/workflows/vanilla-bytecode.yml`](https://github.com/kolto-labs/kotor-decompiled-scripts/blob/main/.github/workflows/vanilla-bytecode.yml)):
   - Runs verifier unit tests (`python3 -B -m unittest discover -s tools`).
   - Builds the pinned `odynsscomp` release binary and downloads SHA-256-verified `nwscript.nss` tables via `tools/fetch_nwscript.py`.
   - Runs `tools/verify_bytecode.py --smoke`, then `--base HEAD^1` on PRs (or `--all` on pushes to `main`).
   - Follows `#include` dependencies transitively within the same game so header edits test every caller.
   - Rejects edits to existing rows of `tools/bytecode/references.tsv`, removed archived executables, or committed `.ncs` binaries.
   - Compares control-flow dispatch forms (`if`/`else if` vs `switch`) using both `odynsscomp` and legacy `nwnnsscomp.exe` under Wine.

## Local verification commands

```bash
# Check all changed vanilla .nss files against main (stage new files first)
python3 tools/verify_bytecode.py --base origin/main

# Check specific script(s)
python3 tools/verify_bytecode.py --paths K1/Data/scripts.bif/01_test.nss

# Reuse downloaded declaration tables
python3 tools/fetch_nwscript.py /path/to/tables
python3 tools/verify_bytecode.py --nwscript-dir /path/to/tables --base origin/main

# Independently confirm digests from a local game install (via kq)
python3 tools/verify_bytecode.py \
  --k1-install /path/to/swkotor \
  --tsl-install /path/to/tsl \
  --paths <script.nss>

# Verifier unit tests (required when editing tools/)
python3 -m unittest discover -s tools -p 'test_*.py'

# NWScript formatting and hygiene check (matches CI)
git -c core.whitespace=blank-at-eol,cr-at-eol,-blank-at-eof,-space-before-tab \
  diff --check --find-renames origin/main HEAD -- ':(icase,glob)**/*.nss'
```

## Rules for contributors

- **Dual-compiler verification for control-flow refactors:** Compile separate fixtures for `switch`/`case`, flat `if`/`else if`, and nested `if`/`else { if ... }` with the same options, compare complete `.ncs` files with `cmp`, and report compiler-to-compiler agreement separately from retail parity. [[`AGENTS.md`](https://github.com/kolto-labs/kotor-decompiled-scripts/blob/main/AGENTS.md)]
- **Formatting discipline:** Follow [`.editorconfig`](https://github.com/kolto-labs/kotor-decompiled-scripts/blob/main/.editorconfig) (`indent_style = tab`, `indent_size = 4`, `trim_trailing_whitespace = true`) and keep formatting-only edits out of functional PRs.
- **No binaries or game data:** Never commit `nwscript.nss`, `*.ncs`, or `nwnnsscomp.exe`.
- **Manifest integrity:** Expected digests in `tools/bytecode/references.tsv` must come only from independently extracted retail archives verified with `kq`, never from compiler output.
- **`K1/Rims/` PRs:** Keep PRs modifying `K1/Rims/` in **draft** status on a reference branch.
- **Evidence in PR descriptions:** Embed actual terminal output beside each verification claim along with the archive container, resource name, SHA-256 digest, compiler revision, and flags needed to reproduce it.

## Related pages

- [Home](Home)
- [Upstream-History-and-Community-Discussions](Upstream-History-and-Community-Discussions)
- [Repository-Layout-and-Game-Versions](Repository-Layout-and-Game-Versions)
- [Decompilation-Limitations-and-Reconstructed-Headers](Decompilation-Limitations-and-Reconstructed-Headers)
