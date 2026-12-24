# Ladhe’s quadruplet windows below (2^{133})

`LadheExtension.verified_133_on_frozen_target` verifies the required strict window for every quadruplet start below (2^{133}) with at least four earlier starts. `LadheExtension.combined_range` checks the exact upper cutoff `10994630183036486366172841778557435113120`, excluded. The result uses the target at baseline `5cc59a43129755ff4114e67a102b24814eaa5023` with SHA-256 `04a3caa8c9160b300df20d985537bae0f00737a9bf6fc9a77b6ba81f60b0ec34`. The unbounded conjecture remains open.

The five new anchors are the values of `K` in `ExtensionOnly.lean`. Each anchor represents the quadruplet beginning at (30k+11). It is at most twice the preceding anchor. For every integer between two successive anchors, the latter supplies a witness in its dyadic window. The first new interval begins at the upper endpoint of the preceding certificate. The new certificate contains 324 Lucas rows.

## Replay

Use Lean 4.35.0 with Mathlib at `56a005855ea17e0b0958f73ec801ae140b0a1679` on the Lean path. Save the fenced Lean and Python sources from the existing finite-certificate issue as `QuadProgress.lean` and `adapt_sparse.py`, respectively. Save the pinned Open Math Agents file as `oma-r2.lean`. [Existing certificate issue](https://github.com/lean4human/L4H-20261223-055312-5F96-LadhePrimeQuadrupletDoubling/issues/2) · [Pinned Open Math Agents source](https://github.com/lefttosolve2/open-math-agents/blob/395ed039b524f28f2530afb6811e5b628ef85345/reductions/oeis-a401787.R2.lean)

Run these commands from this directory after placing the three files there. The single import replacement allows replay with a Mathlib cache that contains the exact modules used.

```sh
cp ../../lean/targets/proposition/Target.lean Target.lean
python3 adapt_sparse.py
python3 - <<'PY'
from pathlib import Path
from hashlib import sha256

p = Path("SparseWitnesses.lean")
expected = "7cabcf5322ef217b47a2ca2b25026b0c006fff34012df837b19425742e373e03"
assert sha256(p.read_bytes()).hexdigest() == expected
p.write_text(p.read_text().replace(
    "import Mathlib\n", "import Mathlib.NumberTheory.LucasPrimality\n", 1))
PY
export LEAN_PATH="$PWD:$LEAN_PATH"
lean -o Target.olean Target.lean
lean -o QuadProgress.olean QuadProgress.lean
lean -o SparseWitnesses.olean SparseWitnesses.lean
lean -o ExtensionOnly.olean ExtensionOnly.lean
lean -o CombinedRange.olean CombinedRange.lean
leanchecker --verbose ExtensionOnly
leanchecker --verbose CombinedRange
```

The replay checked the first eligible start (821) with witness (1481) and both finite-range declarations. The axiom audit for the new declarations reports `propext`, `Classical.choice` and `Quot.sound`.

## Credit and terms

Shubham Ladhe, Saloni Ladhe and Pankaj Ladhe posed the doubling question. Ethant35 supplied the prior certificate and chain method. The earlier Lean4Human adaptation supplies the lower interval. The extended certificate retains Ethant35’s Lucas checker and chain lemmas, with the credited upstream code links and the [Apache-2.0 license](LICENSE-APACHE) and [notice](NOTICE). Codex (GPT-6) found the new anchors, assembled the certificate rows and verified the bridge across the cutoff. The participant’s original additions are contributed under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/).
