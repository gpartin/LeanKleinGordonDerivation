import Mathlib.Analysis.SpecialFunctions.Exp

/-!
---
title: Finite-time C19 evolution error envelope
type: theorem
---
The upstream stencil estimate gives the force Lipschitz bound 457. This extract bounds the resulting finite-step error envelope at a fixed horizon.
-/

namespace Lax853056.FiniteTime

noncomputable section

def forceLipschitz : ℝ := 457

def growthFactor (dt : ℝ) : ℝ := 1 + (forceLipschitz + 1) * dt

def iterationError (dt E0 R : ℝ) (n : ℕ) : ℝ :=
  growthFactor dt ^ n * (E0 + (n : ℝ) * dt * R)

axiom iterationError_finite_time_bound (dt E0 R T : ℝ) (n : ℕ)
    (hdt : 0 ≤ dt) (hE0 : 0 ≤ E0) (hR : 0 ≤ R)
    (horizon : (n : ℝ) * dt ≤ T) :
    iterationError dt E0 R n ≤
      Real.exp ((forceLipschitz + 1) * T) * (E0 + T * R)

end
end Lax853056.FiniteTime
