# Verify vanilla script bytecode

A pull request that separates an include should reproduce the NCS from the
same vanilla game archive. Comparing a new build to a build of the base branch
only proves that the edit preserves what the repository already compiles.

## How the check works

1. Use Git's PR merge result to find changed vanilla NSS files. Follow include
   names transitively within each game to find affected callers. Same-name
   includes in different modules can select extra callers.
2. Compile each affected executable with a pinned odynsscomp revision. The
   compiler searches the source directory before the game's shared include
   directory and gets its action indexes from the game's declaration table.
3. Compare SHA-256 of the complete compiled NCS to the recorded game archive
   digest. The report names the source, container and expected and actual
   digests on a mismatch. A missing reference, removed executable or changed
   include without a covered caller fails the check.
4. Review names, comments, include boundaries and the intent of the change in
   the PR. Bytecode does not preserve the original variable names or comments.

The manifest contains 18,160 archive-specific pairings from the vanilla audit.
CI downloads both game declaration tables from
[KotORPublicDomain's DeNCS resources](https://github.com/KotORPublicDomain/DeNCS/tree/1f87a47fdb93b19a560d07415b025d415a4905d2/src/main/resources).
The downloader pins the commit and verifies the SHA-256 of each download and
each prepared table. The TSL copy needs two signature corrections to match
the audited Steam version. The repository carries no engine tables or NCS
files. TSLRCM is outside the vanilla check.

The check starts with the retail engine tables. For K1 it also tries the
11- and five-argument ActionStartConversation declarations and reports which
table matched. Other historical signatures can still cause a failure.

Every push to `master`, including a PR merge, runs the full vanilla audit.
Open the **Verify archived bytecode** step in that commit's **Vanilla bytecode**
run to see the failures and the total matched. Each push gets its own run, so
a newer merge can arrive while the previous audit is still running. Any
failed comparison makes that commit's audit fail.

The manual workflow defaults to checking the selected branch against its merge
base with master. Choose **all** to audit every paired executable and report
pre-existing failures.
To block merges on PR regressions, require **Verify vanilla NCS** in the
branch rules.

## Run locally

Install [odynsscomp](https://github.com/kolto-labs/odynsscomp) and use the
compiler revision pinned in the workflow for the same results.

    python3 tools/verify_bytecode.py --base origin/master
    python3 tools/verify_bytecode.py --paths K1/Data/scripts.bif/01_test.nss
    python3 tools/verify_bytecode.py --all --jobs 8

The verifier fetches the pinned declarations when needed. To reuse downloads
locally, run `python3 tools/fetch_nwscript.py /path/to/tables` and pass
`--nwscript-dir /path/to/tables`. The verifier checks their digests before use.

Stage newly added files before running the local Git diff check.

To independently confirm a digest from an installed game, add
`--k1-install /path/to/swkotor` or `--tsl-install /path/to/tsl`. This uses
[kq](https://github.com/kolto-labs/kq) to read the specific container at the
selected paths. It ignores override precedence. To inspect a mismatching
reference without changing the repository, use `kq cat --from` with the same
archive label and `--disasm`. Kotor MCP exposes that lookup as `kq_cat`, so
the same archive can be inspected during review.

Existing manifest rows cannot be replaced by the PR being tested. New rows
must come from an independently extracted archive. Verify the published digest
with kq before approving a new row. Compiler output is evidence for the source
under review and must never supply the expected digest.

## Prior work

[The 73-script include separation](https://github.com/kolto-labs/kotor-decompiled-scripts/pull/3)
compiled the old and new source and compared both outputs. This workflow
compares against the installed game instead.

[PyKotor PR #78](https://github.com/NickHugi/PyKotor/pull/78) lets the toolset
look up existing NSS before decompiling an NCS. That is a source lookup feature.
I could not confirm an earlier CI branch in the currently published
[OpenKotOR](https://github.com/OpenKotOR/PyKotor) or
[NickHugi](https://github.com/NickHugi/PyKotor) PyKotor refs.

DarthParametric described the earlier PyKotor comparison action in
OpenKotOR's reone channel. It reported bytecode mismatches and included
expected failures for known historical differences. Both PyKotor repositories
retain an installation compiler harness. It collects scripts, stages sources
and includes, runs multiple compilers, and compares outputs. I found no
published branch that establishes the exact action DarthParametric ran or
confirms that checked-in NCS files were the reason a PR was declined.

- [OpenKotOR installation harness](https://github.com/OpenKotOR/PyKotor/blob/master/Libraries/PyKotor/tests/resource/formats/pytest_ncs_compile_installation.py)
- [NickHugi installation harness](https://github.com/NickHugi/PyKotor/blob/master/tests/resource/formats/pytest_ncs_compile_installation.py)
