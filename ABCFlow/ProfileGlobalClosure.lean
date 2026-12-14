/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.PeriodicProfileReconstruction
import Mathlib.Algebra.Ring.Periodic

/-! Exact global identification and closed global quantitative constraints.
No quantitative gluing theorem for arbitrary envelope members is assumed. -/
set_option autoImplicit false
noncomputable section
open scoped NNReal

namespace ABCFlow.NormalizedProfiles

variable {T : ℝ} [Fact (0 < T)]

theorem reconstruct_eq_global (p : Profile T) (P : ℝ → ℝ × ℝ)
    (hdeck : ∀ u, P (u + T) = P u + (T, 0))
    (hrestrict : ∀ v : Set.Icc (0 : ℝ) T, p v = P v) (u : ℝ) :
    reconstruct p u = P u := by
  let D : ℝ → ℝ × ℝ := fun v => P v - (v, 0)
  have hD : Function.Periodic D T := by
    intro v
    dsimp [D]
    rw [hdeck]
    ext <;> simp only [Prod.fst_sub, Prod.snd_sub, Prod.fst_add, Prod.snd_add] <;> ring
  obtain ⟨v, hv, he⟩ := AddCircle.eq_coe_Ico (u : AddCircle T)
  have hsame : D v = D u := by
    calc
      D v = hD.lift (v : AddCircle T) := (hD.lift_coe v).symm
      _ = hD.lift (u : AddCircle T) := congrArg hD.lift he
      _ = D u := hD.lift_coe u
  change P v - (v, 0) = P u - (u, 0) at hsame
  rw [reconstruct_of_rep p u v hv he, hrestrict, hsame]
  abel

theorem closed_global_angular_lipschitz (κ : ℝ≥0) :
    IsClosed {p : Profile T | LipschitzWith κ (fun u => (reconstruct p u).1 - u)} := by
  exact (isClosed_setOf_lipschitzWith κ).preimage
    (continuous_pi (fun u => (reconstruct_profile_lipschitz u).continuous.fst.sub continuous_const))

theorem closed_global_radial_lipschitz (κ : ℝ≥0) :
    IsClosed {p : Profile T | LipschitzWith κ (fun u => (reconstruct p u).2)} := by
  exact (isClosed_setOf_lipschitzWith κ).preimage
    (continuous_pi (fun u => (reconstruct_profile_lipschitz u).continuous.snd))

theorem closure_global_lipschitz {A : Set (Profile T)} (κ η : ℝ≥0)
    (hA : ∀ p ∈ A,
      LipschitzWith κ (fun u => (reconstruct p u).1 - u) ∧
      LipschitzWith η (fun u => (reconstruct p u).2)) :
    ∀ p ∈ closure A,
      LipschitzWith κ (fun u => (reconstruct p u).1 - u) ∧
      LipschitzWith η (fun u => (reconstruct p u).2) := by
  exact closure_minimal hA
    ((closed_global_angular_lipschitz κ).inter (closed_global_radial_lipschitz η))

end ABCFlow.NormalizedProfiles

