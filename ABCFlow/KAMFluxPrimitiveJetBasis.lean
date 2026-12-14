/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreFluxInverse
import ABCFlow.LocalJetComposition
import Mathlib.Analysis.Calculus.FDeriv.Symmetric

/-! Actual fixed-anchor primitive jets reduce to density derivatives.
The anchor remains a constant parameter through every differentiation.
The seven independent Hessian/cubic basis entries require only five density
derivatives; the two pure vertical entries vanish exactly at the anchor. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.KAM
open LocalJet

def fluxAxis (j : Fin 2) : Plane := Pi.single j 1

theorem integralPrimitive_first_axis (c : Core) (a₀ : ℝ) (x : Plane) :
    fderiv ℝ (integralPrimitive c a₀) x (fluxAxis 0) = density c x := by
  have hx : (![x 0,x 1] : Plane) = x := by ext i; fin_cases i <;> rfl
  simpa only [hx, fluxAxis] using TriangularStraightening.first_partial
    (integralPrimitive_analyticAt c a₀ ![x 0,x 1]).differentiableAt
    (integralPrimitive_hasDerivAt c a₀ (x 0) (x 1))

theorem integralPrimitive_second_first_axis (c : Core) (a₀ : ℝ) (x u : Plane) :
    second (integralPrimitive c a₀) x u (fluxAxis 0) = fderiv ℝ (density c) x u := by
  rw [← first_fderiv (integralPrimitive_contDiff c a₀ 2).contDiffAt]
  have he : (fun y => fderiv ℝ (integralPrimitive c a₀) y (fluxAxis 0)) = density c :=
    funext (integralPrimitive_first_axis c a₀)
  rw [he]

theorem integralPrimitive_third_first_axis (c : Core) (a₀ : ℝ) (x w u : Plane) :
    third (integralPrimitive c a₀) x w u (fluxAxis 0) = second (density c) x w u := by
  rw [← second_fderiv (integralPrimitive_contDiff c a₀ 3).contDiffAt]
  have he : (fun y => second (integralPrimitive c a₀) y u (fluxAxis 0)) =
      (fun y => fderiv ℝ (density c) y u) :=
    funext (fun y => integralPrimitive_second_first_axis c a₀ y u)
  rw [he, first_fderiv (density_contDiff c 2).contDiffAt]

private theorem primitive_second_symm (c : Core) (a₀ : ℝ) (x u v : Plane) :
    second (integralPrimitive c a₀) x u v = second (integralPrimitive c a₀) x v u :=
  ((integralPrimitive_contDiff c a₀ 2).contDiffAt.isSymmSndFDerivAt (by norm_num)).eq u v

private theorem primitive_third_swap_first (c : Core) (a₀ : ℝ) (x w u v : Plane) :
    third (integralPrimitive c a₀) x w u v = third (integralPrimitive c a₀) x u w v := by
  have hf : ContDiffAt ℝ 3 (integralPrimitive c a₀) x :=
    (integralPrimitive_contDiff c a₀ 3).contDiffAt
  have hs := ((hf.fderiv_right
    (m := 2) (by norm_num)).isSymmSndFDerivAt (by norm_num)).eq w u
  exact congrArg (fun L => L v) hs

private theorem primitive_third_swap_last (c : Core) (a₀ : ℝ) (x w u v : Plane) :
    third (integralPrimitive c a₀) x w u v = third (integralPrimitive c a₀) x w v u := by
  rw [← second_fderiv (integralPrimitive_contDiff c a₀ 3).contDiffAt,
    ← second_fderiv (integralPrimitive_contDiff c a₀ 3).contDiffAt]
  have he : (fun y => second (integralPrimitive c a₀) y u v) =
      (fun y => second (integralPrimitive c a₀) y v u) :=
    funext (fun y => primitive_second_symm c a₀ y u v)
  rw [he]

theorem integralPrimitive_vertical_iterated (c : Core) (m : Plane) (n : ℕ) (hn : n ≠ 0) :
    iteratedFDeriv ℝ n (integralPrimitive c (m 0)) m (fun _ => fluxAxis 1) = 0 := by
  let L : ℝ →L[ℝ] Plane := ContinuousLinearMap.pi ![0, ContinuousLinearMap.id ℝ ℝ]
  let f : Plane → ℝ := fun v => integralPrimitive c (m 0) (m + v)
  have hf : ContDiff ℝ n f := (integralPrimitive_contDiff c (m 0) n).comp
    (contDiff_const.add contDiff_id)
  have he : f ∘ L = fun _ : ℝ => (0 : ℝ) := by
    funext s
    simp [f, L, integralPrimitive]
  have h := congrArg (fun A => A (fun _ : Fin n => (1 : ℝ)))
    (L.iteratedFDeriv_comp_right hf 0 le_rfl)
  rw [he, iteratedFDeriv_const_of_ne hn] at h
  change (0 : ℝ) = iteratedFDeriv ℝ n f (L 0) (fun _ => L 1) at h
  have hL : L 1 = fluxAxis 1 := by ext i; fin_cases i <;> simp [L, fluxAxis]
  simpa only [Pi.zero_apply, ContinuousLinearMap.map_zero, f,
    iteratedFDeriv_comp_add_left, add_zero, hL] using h.symm

theorem integralPrimitive_core_hessian_basis (c : Core) (m : Plane) :
    second (integralPrimitive c (m 0)) m (fluxAxis 0) (fluxAxis 0) =
      fderiv ℝ (density c) m (fluxAxis 0) ∧
    second (integralPrimitive c (m 0)) m (fluxAxis 0) (fluxAxis 1) =
      fderiv ℝ (density c) m (fluxAxis 1) ∧
    second (integralPrimitive c (m 0)) m (fluxAxis 1) (fluxAxis 1) = 0 := by
  refine ⟨integralPrimitive_second_first_axis c (m 0) m (fluxAxis 0), ?_, ?_⟩
  · rw [primitive_second_symm]
    exact integralPrimitive_second_first_axis c (m 0) m (fluxAxis 1)
  · rw [second_eq_iterated]
    have he : (![fluxAxis 1,fluxAxis 1] : Fin 2 → Plane) = fun _ => fluxAxis 1 := by
      funext i; fin_cases i <;> rfl
    rw [he]
    exact integralPrimitive_vertical_iterated c m 2 (by decide)

theorem integralPrimitive_core_cubic_basis (c : Core) (m : Plane) :
    third (integralPrimitive c (m 0)) m (fluxAxis 0) (fluxAxis 0) (fluxAxis 0) =
      second (density c) m (fluxAxis 0) (fluxAxis 0) ∧
    third (integralPrimitive c (m 0)) m (fluxAxis 0) (fluxAxis 0) (fluxAxis 1) =
      second (density c) m (fluxAxis 0) (fluxAxis 1) ∧
    third (integralPrimitive c (m 0)) m (fluxAxis 0) (fluxAxis 1) (fluxAxis 1) =
      second (density c) m (fluxAxis 1) (fluxAxis 1) ∧
    third (integralPrimitive c (m 0)) m (fluxAxis 1) (fluxAxis 1) (fluxAxis 1) = 0 := by
  refine ⟨integralPrimitive_third_first_axis c (m 0) m (fluxAxis 0) (fluxAxis 0), ?_, ?_, ?_⟩
  · rw [primitive_third_swap_last]
    exact integralPrimitive_third_first_axis c (m 0) m (fluxAxis 0) (fluxAxis 1)
  · rw [primitive_third_swap_first, primitive_third_swap_last]
    exact integralPrimitive_third_first_axis c (m 0) m (fluxAxis 1) (fluxAxis 1)
  · rw [third_eq_iterated]
    have he : (![fluxAxis 1,fluxAxis 1,fluxAxis 1] : Fin 3 → Plane) = fun _ => fluxAxis 1 := by
      funext i; fin_cases i <;> rfl
    rw [he]
    exact integralPrimitive_vertical_iterated c m 3 (by decide)

end ABCFlow.KAM

