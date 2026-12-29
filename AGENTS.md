# AGENTS.md

## Mandatory bytecode verification

Every change to vanilla `.nss` sources or includes must reproduce the exact
retail NCS bytes from the matching game archive. Successful compilation,
identical runtime behavior, and equal file sizes do not prove parity.

- See [docs/bytecode-validation.md](docs/bytecode-validation.md) for how the
  CI check, declaration tables, and manifest work.
- Verify changes before reporting them as complete, and report failed, skipped,
  and blocked checks explicitly.
- Embed actual terminal output beside each verification claim in PR
  descriptions and agent responses, followed by the exact commands needed to
  reproduce the checks (including compiler revisions, flags, routine table,
  and archive/resource names).

## Standard local checks

Use the `odynsscomp` revision pinned in
`.github/workflows/vanilla-bytecode.yml` when reproducing CI results.

- Changed-script bytecode check (stage newly added files first):
  `python3 tools/verify_bytecode.py --base origin/master`
- Specific script(s):
  `python3 tools/verify_bytecode.py --paths <path/to/script.nss>`
- Full audit:
  `python3 tools/verify_bytecode.py --all --jobs 8`
- Reuse downloaded declaration tables:
  `python3 tools/fetch_nwscript.py /path/to/tables` and pass
  `--nwscript-dir /path/to/tables`
- Independently confirm digests from a local game install (via `kq`):
  add `--k1-install /path/to/swkotor` or `--tsl-install /path/to/tsl`
- Verifier unit tests (required when editing `tools/`):
  `python3 -m unittest discover -s tools -p 'test_*.py'`
- NWScript formatting and hygiene check (matches
  `.github/workflows/nwscript-style.yml`):
  `git -c core.whitespace=blank-at-eol,cr-at-eol,-blank-at-eof,-space-before-tab diff --check --find-renames origin/master HEAD -- ':(icase,glob)**/*.nss'`

## Control-flow refactors and dual-compiler checks

- For any control-flow cleanup (for example, `switch`/`case` vs flat
  `if`/`else if` vs nested `if`/`else { if ... }`), compile separate fixtures
  with the same game target, routine table, include inputs, and compiler
  options. Keep cases, conditions, bodies, evaluation order, and unrelated
  source identical where the syntax allows.
- Compare the complete NCS outputs with `cmp` and capture the exit statuses.
- Repeat the comparison with a second compiler (such as `nwnnsscomp.exe`) where
  available. Report compiler-to-compiler agreement separately from agreement
  with retail. If a second compiler or the retail archive is unavailable, state
  which comparison remains unverified.
- On any mismatch, report both file sizes, distinguish the 13-byte NCS header
  from the first differing instruction offset, and explain the instruction
  change using a hex dump or disassembly (`kq cat --from <archive> --disasm` or
  `nwnnsscomp.exe -d`).

## Manifest and archive integrity

- Never replace existing manifest digests to match compiler output. Expected
  digests must come only from independently extracted retail game archives
  verified with `kq`.
- Never commit game data or compiler binaries (`nwscript.nss`, `*.ncs`,
  `nwnnsscomp.exe`).
- TSLRCM is outside the vanilla bytecode check.

## Branch and PR hygiene

- Keep any PR that adds or modifies `K1/Rims/` scripts in **draft** status on a
  reference branch (KotOR I does not load `K1/Rims/`).
- Include the exact archive container, resource name, and SHA-256 digest when
  claiming vanilla parity.
