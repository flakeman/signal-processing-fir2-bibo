import Mathlib.Basic.Real.Basic
import Mathlib.Tactic

namespace SignalProcessing

/-- 2-tap Finite Impulse Response (FIR) filter parameters over `ℝ`. -/
structure FIR2 where
  b0 : ℝ
  b1 : ℝ

/-- Output of the 2-tap FIR filter at samples `(x_n, x_{n-1})`. -/
def applyFIR2 (f : FIR2) (x0 x1 : ℝ) : ℝ :=
  f.b0 * x0 + f.b1 * x1

/-- L1 impulse-response norm `|b0| + |b1|`. -/
def l1Norm (f : FIR2) : ℝ :=
  |f.b0| + |f.b1|

/-- End-to-end FIR filter theorem:
(1) linearity, (2) DC gain at constant input `c` equals `(b0 + b1) * c`,
(3) BIBO stability: if `|x0| ≤ M` and `|x1| ≤ M`, then `|y| ≤ (|b0| + |b1|) * M`. -/
theorem fir2_bibo_and_linear_e2e (f : FIR2) (x0 x1 y0 y1 c M : ℝ)
    (hx0 : |x0| ≤ M) (hx1 : |x1| ≤ M) :
    applyFIR2 f (x0 + y0) (x1 + y1) = applyFIR2 f x0 x1 + applyFIR2 f y0 y1 ∧
    applyFIR2 f c c = (f.b0 + f.b1) * c ∧
    |applyFIR2 f x0 x1| ≤ l1Norm f * M := by
  refine ⟨by dsimp only [applyFIR2]; ring, by dsimp only [applyFIR2]; ring, ?_⟩
  dsimp only [applyFIR2, l1Norm]
  calc
    |f.b0 * x0 + f.b1 * x1| ≤ |f.b0 * x0| + |f.b1 * x1| := abs_add_le _ _
    _ = |f.b0| * |x0| + |f.b1| * |x1| := by rw [abs_mul, abs_mul]
    _ ≤ |f.b0| * M + |f.b1| * M := by
        exact add_le_add
          (mul_le_mul_of_nonneg_left hx0 (abs_nonneg _))
          (mul_le_mul_of_nonneg_left hx1 (abs_nonneg _))
    _ = (|f.b0| + |f.b1|) * M := by ring

#print axioms fir2_bibo_and_linear_e2e

end SignalProcessing
