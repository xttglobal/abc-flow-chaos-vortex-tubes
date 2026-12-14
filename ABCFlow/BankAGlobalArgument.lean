/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.GlobalPlanarArgument
import ABCFlow.BankAExact

/-! The Bank A projective equation for a constructed global angle of a
nonvanishing actual adjoint solution. The reduced-plane premise expresses
annihilation of the invariant-line tangent and does not assume an angle. -/
set_option autoImplicit false
noncomputable section
namespace ABCFlow.BankAGlobalArgument
open BankA

theorem exists_projective_argument {s : ℝ → ℝ} {n : ℝ → Space}
    (hd : ∀ t, HasDerivAt n (normalField (arc (s t)) (n t)) t)
    (hn : ∀ t, n t ≠ 0) (hplane : ∀ t, n t 2 = n t 0) (t₀ : ℝ) :
    ∃ ψ ρ : ℝ → ℝ,
      ψ t₀ = Complex.arg ((n t₀ 0 : ℂ) + (n t₀ 1 : ℂ) * Complex.I) ∧
      Continuous ψ ∧ Continuous ρ ∧ (∀ t, 0 < ρ t) ∧
      (∀ t, n t = ρ t • ![Real.cos (ψ t),Real.sin (ψ t),Real.cos (ψ t)]) ∧
      ∀ t, HasDerivAt ψ (projectiveField (s t) (ψ t)) t := by
  have heq (t : ℝ) : n t = ![n t 0,n t 1,n t 0] := by
    ext i
    fin_cases i <;> simp [hplane]
  have hu (t : ℝ) : HasDerivAt (fun r => n r 0)
      (Real.cos (s t + Real.pi/4) * n t 0 + Real.sin (s t + Real.pi/4) * n t 1) t := by
    have h := hasDerivAt_pi.mp (hd t) 0
    rw [heq t,normalField_arc] at h
    exact h
  have hv (t : ℝ) : HasDerivAt (fun r => n r 1) (Real.sqrt 2 * n t 0) t := by
    have h := hasDerivAt_pi.mp (hd t) 1
    rw [heq t,normalField_arc] at h
    exact h
  have hne (t : ℝ) : n t 0 ≠ 0 ∨ n t 1 ≠ 0 := by
    by_contra h
    push_neg at h
    apply hn t
    rw [heq t,h.1,h.2]
    ext i
    fin_cases i <;> rfl
  obtain ⟨ψ,ρ,hψ₀,hψc,hρc,hρ,hr,hdψ⟩ :=
    GlobalPlanarArgument.exists_argument hu hv hne t₀
  refine ⟨ψ,ρ,hψ₀,hψc,hρc,hρ,?_,?_⟩
  · intro t
    rw [heq t,(hr t).1,(hr t).2]
    ext i
    fin_cases i <;> rfl
  · intro t
    have hden : n t 0 ^ 2 + n t 1 ^ 2 = ρ t ^ 2 := by
      rw [(hr t).1,(hr t).2]
      calc
        (ρ t * Real.cos (ψ t))^2 + (ρ t * Real.sin (ψ t))^2 =
            ρ t^2 * (Real.cos (ψ t)^2 + Real.sin (ψ t)^2) := by ring
        _ = ρ t^2 := by rw [Real.cos_sq_add_sin_sq,mul_one]
    have hvalue : (n t 0 * (Real.sqrt 2 * n t 0) - n t 1 *
        (Real.cos (s t + Real.pi/4) * n t 0 + Real.sin (s t + Real.pi/4) * n t 1)) /
        (n t 0^2 + n t 1^2) = projectiveField (s t) (ψ t) := by
      rw [hden]
      apply (div_eq_iff (pow_ne_zero 2 (hρ t).ne')).mpr
      rw [(hr t).1,(hr t).2]
      unfold projectiveField
      ring
    simpa only [hvalue] using hdψ t

end ABCFlow.BankAGlobalArgument
