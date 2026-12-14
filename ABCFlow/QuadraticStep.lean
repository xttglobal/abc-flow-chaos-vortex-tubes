/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.QuadraticStepBounds

/-! # Soundness of the finite quadratic moving-frame checker -/

set_option autoImplicit false

namespace ABCFlow.QuadraticStepCertificate

/-- Every represented input point reaches the output quadratic set at
the declared physical time, with exactly the same two source parameters. -/
theorem sound (c : QuadraticStepCertificate) (h : c.check = true)
    {ξ : Fin 2 → ℝ} {y : Space} (hy : c.input.MemAt ξ y) :
    c.output.MemAt ξ (coverFlow (c.base.position.time : ℝ) y) := by
  obtain ⟨hξ, η, hη, rfl⟩ := hy
  let r := coverFlow (c.base.position.time : ℝ) (c.input.point ξ η) - c.outputPolynomial ξ
  let η' := c.recenter.coordinates r
  have hr : affineCombination c.output.remainderFrame η' = r :=
    c.recenter.reconstruct (valid_of_check h).2.2.2.2.1 r
  have hη' (j : Fin 3) : η' j ∈ c.output.remainderBox j := by
    apply RationalInterval.mem_of_included ((valid_of_check h).2.2.2.2.2.1 j)
    have hh := c.transformed_remainder_mem h hξ hη (c.inverse j)
    simpa only [rationalRow_apply, η', FrameRecenterCertificate.coordinates, recenter, r] using hh
  refine ⟨fun j => RationalInterval.mem_of_included ((valid_of_check h).2.2.1 j) (hξ j),
    η', hη', ?_⟩
  change coverFlow (c.base.position.time : ℝ) (c.input.point ξ η) =
    c.outputPolynomial ξ + affineCombination c.output.remainderFrame η'
  rw [hr]
  dsimp only [r]
  abel

/-- Every physical time in the step is enclosed, including both endpoints
and every source and remainder parameter allowed by input membership. -/
theorem tube_sound (c : QuadraticStepCertificate) (h : c.check = true)
    {ξ : Fin 2 → ℝ} {y : Space} (hy : c.input.MemAt ξ y)
    {t : ℝ} (ht : t ∈ Set.Icc 0 (c.base.position.time : ℝ)) :
    ∀ i, coverFlow t y i ∈ c.tubeBox i := by
  obtain ⟨hξ, η, hη, rfl⟩ := hy
  intro i
  exact RationalInterval.mem_of_included ((valid_of_check h).2.2.2.2.2.2 i)
    (c.tube_candidate_mem h hξ hη ht i)

end ABCFlow.QuadraticStepCertificate
