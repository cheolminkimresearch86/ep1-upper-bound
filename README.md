# EP1 unconditional strict upper bound

This substantive Lean 4 formalization certifies the strict upper bound C₁ < 6604/5000 = 1.3208 for the original full Carneiro–Milinovich–Ramos EP1 problem. It verifies a normalized real Schwartz witness of strict cost below that threshold, the nonemptiness and lower boundedness of the normalized ratio set, and the strict infimum bound. The result is unconditional. The CGL test and CMR upper endpoint are prior work; the contribution here is their formal certification, not a claim of a new numerical upper bound.

## Formal statements and verification

`Challenge.lean` independently specifies the Fourier convention, cost, admissible class and ratio set. Its intentional theorem placeholders are specifications. `Solution.lean` proves the eight compared contracts in `comparator.json` using the accompanying implementation modules. Only the standard three Lean axioms are permitted. The project pins Lean 4.36.0, Mathlib and its transitive dependencies. See [VALIDATION.md](VALIDATION.md) for the two successful clean Work 16 R2 replays using Comparator, Lean, NanoDa and con-ron. The latter accepted 54,184 declarations in each run, including dependencies. This packaging revision has not run new kernels. External verification and independent human review of this upper-bound result are not yet recorded.

To check file integrity from the repository root, use:

```sh
sha256sum -c SHA256SUMS
sha256sum -c REGISTRY_SOURCE_SHA256SUMS
```

The historical `FROZEN_SOURCE_SHA256SUMS` remains unchanged from the verified R2 archive; its original Lake configuration is superseded by the registry build configuration. `REGISTRY_SOURCE_SHA256SUMS` binds the current versions of those same source paths, with only `lakefile.toml` changed. All Lean files and theorem contracts are byte-identical to R2. For mechanical reproduction use the pinned public dependency versions and a host that supports Lean Comparator's sandbox. See the [Palomar submission instructions](https://palomar-registry.org/how-to-submit) for the external verification procedure. The previously registered EP1 lower bound is a separate result, [PALOMAR-2026-11-30-000042 v1](https://palomar-registry.org/entry.html?id=PALOMAR-2026-11-30-000042&version=1).

## Lake build configuration repair

The previous A submission (run 46558998243) stopped in the Solution build before the external kernels ran: Lake did not recognize `EP1UpperPublic`. The build-configuration repair registers all 83 supporting modules in a declarative Lake library and retains independent Challenge and Solution targets. The existing Mathlib lock and every Lean source are unchanged. Static module and checksum checks passed. Work 18 ran the pinned standard `lake build Solution` from zero project objects on 2026-12-01 KST: exit 0, 84/84 expected project modules, 601.916 seconds. All 109 candidate input files retained their SHA-256 hashes. The independent Challenge was not built by this target. No new three-kernel run or external registry acceptance is claimed.

## Numerical provenance and licensing

The numerical witness is credited to Andrés Chirre, Felipe Gonçalves and David de Laat, arXiv:1810.08843v2, ancillary `Z-40.txt`, and the upper endpoint to Carneiro, Milinovich and Ramos. The full certificate includes the exact rational representation of the first 41 × 41 matrix and its radius, and independently calculated verification data. It does not include the upstream raw file or Julia software. See [RIGHTS.md](RIGHTS.md) for the scope of author-owned Apache-2.0 and CC BY 4.0 grants, the source attribution, and the outstanding third-party rights uncertainty. Historical notices refer to earlier distributions and remain unmodified. No third-party redistribution permission or endorsement is asserted.

The author has directed the research and selected its scope. AI assistance and review limitations are described in `formalization.yaml`. The owner must make the public release decision and personally complete any registry submission declarations.
