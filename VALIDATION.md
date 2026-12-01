# Work 16 verification record — A

For the original full CMR EP1 class, a normalized Schwartz witness gives C₁ < 6604/5000 = 1.3208, unconditionally.

Recorded 2026-11-30 KST. The exact R2 frozen source archive SHA-256 is `250e0b2c71823a1c8c5187c7e914de0d5cf5161862cb5fa3c59fded0bab6568c`. Both first and returned clean builds started from zero project objects and accepted the same 8 contracts by native Comparator, Lean, NanoDa and con-ron (`--jobs=2 --verified`, stock fuel). Each con-ron run accepted 54,184 declarations including dependencies. The source tree contains 85 Lean modules (84 implementation modules plus the independent Challenge) and 92 total files. Permitted axiom closure: propext, Classical.choice, Quot.sound. Original Work 13 tests are historical evidence; they are not new verification of this packaging.

Three negative controls rejected changed threshold, strictness and a forbidden axiom; the original was restored and accepted. The two replays matched 425 build artifacts and 84 body inventories. Earlier Work 13 accepted 54,234 declarations; the new count is 54,184, and a complete historical per-name ledger is unavailable.

Work 17 checked source reconstruction and packaging only. No new Lean or kernel run. External validation of this A/B candidate remains pending. V3 lower bound is separately registered: https://palomar-registry.org/entry.html?id=PALOMAR-2026-11-30-000042&version=1 . It is not an external validation of this result.

## Registry build-configuration repair (2026-12-01)

The previous A submission (run 46558998243) stopped in the Solution build before the external kernels ran: Lake did not recognize `EP1UpperPublic`. The build-configuration repair registers all 83 supporting modules in a declarative Lake library and retains independent Challenge and Solution targets. The existing Mathlib lock and every Lean source are unchanged. Static module and checksum checks passed. Work 18 ran the pinned standard `lake build Solution` from zero project objects on 2026-12-01 KST: exit 0, 84/84 expected project modules, 601.916 seconds. All 109 candidate input files retained their SHA-256 hashes. The independent Challenge was not built by this target. No new three-kernel run or external registry acceptance is claimed.

The earlier local passes used a direct, dependency-ordered Lean compilation driver. They remain historical evidence for the original source. The original frozen manifest is preserved verbatim; the current source manifest changes only the Lake configuration digest. No new three-kernel pass is claimed for this packaging revision.

Work 18 local build evidence: candidate ZIP SHA-256 `38faa550d7736580abfb68d25565302dda60da03f6893f2681e17d9b299b92f4`; final evidence ZIP SHA-256 `22989c54e2bfa40d91d2769ae0f0f292a9f2a5fdf1183391ffa2a2e8f2ae361d`. The recorded verification is of the exact Lake configuration and Lean source in that candidate; this release updates only descriptive records and their checksums after the build.
