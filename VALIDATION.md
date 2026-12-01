# Work 16 verification record — A

For the original full CMR EP1 class, a normalized Schwartz witness gives C₁ < 6604/5000 = 1.3208, unconditionally.

Recorded 2026-11-30 KST. The exact R2 frozen source archive SHA-256 is `250e0b2c71823a1c8c5187c7e914de0d5cf5161862cb5fa3c59fded0bab6568c`. Both first and returned clean builds started from zero project objects and accepted the same 8 contracts by native Comparator, Lean, NanoDa and con-ron (`--jobs=2 --verified`, stock fuel). Each con-ron run accepted 54,184 declarations including dependencies. The source tree contains 85 Lean modules (84 implementation modules plus the independent Challenge) and 92 total files. Permitted axiom closure: propext, Classical.choice, Quot.sound. Original Work 13 tests are historical evidence; they are not new verification of this packaging.

Three negative controls rejected changed threshold, strictness and a forbidden axiom; the original was restored and accepted. The two replays matched 425 build artifacts and 84 body inventories. Earlier Work 13 accepted 54,234 declarations; the new count is 54,184, and a complete historical per-name ledger is unavailable.

Work 17 checked source reconstruction and packaging only. No new Lean or kernel run. External validation of this A/B candidate remains pending. V3 lower bound is separately registered: https://palomar-registry.org/entry.html?id=PALOMAR-2026-11-30-000042&version=1 . It is not an external validation of this result.
