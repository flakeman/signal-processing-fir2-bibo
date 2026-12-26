# 2-Tap FIR Filter Linearity and BIBO Stability in Lean 4 (`Mathlib4`)

Machine-checked formalization over `ℝ` (`Mathlib4`) in **Lean 4** (`leanprover/lean4:v4.38.0-rc2`).

**Author:** Vladimir Kulanov (`flakeman`)  
**Domain:** Statistics Signals & Finance / Signal Processing

## Verification
- `lake env lean SignalProcessingModel.lean` → **exit code `0`** (0 errors, 0 `sorry`, 0 `admit`).
- `#print axioms fir2_bibo_and_linear_e2e` → `[propext, Classical.choice, Quot.sound]`.
