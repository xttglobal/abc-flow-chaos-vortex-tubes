/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Analysis.Calculus.InverseFunctionTheorem.ApproximatesLinearOn
import Mathlib.Analysis.Complex.Basic

/-! A single quantitative near-identity inverse on its full actual image.
Target containment and inverse identities always retain domain membership. -/
set_option autoImplicit false
noncomputable section
open scoped NNReal

namespace ABCFlow.NearIdentity

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]
  [CompleteSpace E] [NontrivialTopology E]

def perturb (H : E → E) (x : E) : E := x+H x

theorem approximates_of_lipschitz {H : E → E} {S : Set E} {κ : ℝ≥0}
    (h : LipschitzOnWith κ H S) :
    ApproximatesLinearOn (perturb H) (ContinuousLinearMap.id ℂ E) S κ := by
  intro x hx y hy
  have he : perturb H x-perturb H y-(ContinuousLinearMap.id ℂ E) (x-y)=H x-H y := by
    simp only [perturb,ContinuousLinearMap.id_apply]; abel
  rw [he]
  exact (lipschitzOnWith_iff_norm_sub_le.mp h) hx hy

private theorem id_small {κ : ℝ≥0} (hκ : κ<1) :
    Subsingleton E ∨ κ<‖((ContinuousLinearEquiv.refl ℂ E).symm : E →L[ℂ] E)‖₊⁻¹ := by
  right
  simpa only [ContinuousLinearEquiv.refl_symm,ContinuousLinearEquiv.coe_refl,
    ContinuousLinearMap.nnnorm_id,inv_one] using hκ

def equiv {H : E → E} {S : Set E} {κ : ℝ≥0} (hS : IsOpen S) (hκ : κ<1)
    (ha : ApproximatesLinearOn (perturb H) (ContinuousLinearMap.id ℂ E) S κ) :
    OpenPartialHomeomorph E E :=
  (ha : ApproximatesLinearOn (perturb H) (ContinuousLinearEquiv.refl ℂ E : E →L[ℂ] E) S κ).toOpenPartialHomeomorph
    (f' := ContinuousLinearEquiv.refl ℂ E) (perturb H) S (id_small hκ) hS

theorem equiv_spec {H : E → E} {S : Set E} {κ : ℝ≥0} (hS : IsOpen S) (hκ : κ<1)
    (ha : ApproximatesLinearOn (perturb H) (ContinuousLinearMap.id ℂ E) S κ) :
    (equiv hS hκ ha : E → E)=perturb H ∧
      (equiv hS hκ ha).source=S ∧ (equiv hS hκ ha).target=perturb H '' S :=
  ⟨rfl,rfl,rfl⟩

theorem closedBall_subset_target {H : E → E} {S : Set E} {κ : ℝ≥0}
    (hS : IsOpen S) (hκ : κ<1)
    (ha : ApproximatesLinearOn (perturb H) (ContinuousLinearMap.id ℂ E) S κ)
    {q : E} {ρ : ℝ} (hρ : 0≤ρ) (hball : Metric.closedBall q ρ⊆S) :
    Metric.closedBall (perturb H q) ((1-(κ : ℝ))*ρ)⊆(equiv hS hκ ha).target := by
  have hh := (ha : ApproximatesLinearOn (perturb H)
    (ContinuousLinearEquiv.refl ℂ E : E →L[ℂ] E) S κ).closedBall_subset_target
      (f' := ContinuousLinearEquiv.refl ℂ E) (id_small hκ) hS hρ hball
  simpa only [equiv,ContinuousLinearEquiv.refl_symm,ContinuousLinearEquiv.coe_refl,
    ContinuousLinearMap.nnnorm_id,NNReal.coe_one,inv_one] using hh

theorem mem_target_of_displacement {H : E → E} {S : Set E} {κ : ℝ≥0}
    (hS : IsOpen S) (hκ : κ<1)
    (ha : ApproximatesLinearOn (perturb H) (ContinuousLinearMap.id ℂ E) S κ)
    {q : E} {ρ : ℝ} (hρ : 0≤ρ) (hball : Metric.closedBall q ρ⊆S)
    (hH : ‖H q‖≤(1-(κ : ℝ))*ρ) : q∈(equiv hS hκ ha).target := by
  apply closedBall_subset_target hS hκ ha hρ hball
  simpa only [Metric.mem_closedBall,dist_eq_norm,perturb,sub_add_eq_sub_sub,sub_self,zero_sub,norm_neg] using hH

theorem inverse_lipschitz {H : E → E} {S : Set E} {κ : ℝ≥0}
    (hS : IsOpen S) (hκ : κ<1)
    (ha : ApproximatesLinearOn (perturb H) (ContinuousLinearMap.id ℂ E) S κ) :
    LipschitzOnWith ((1-κ)⁻¹) (equiv hS hκ ha).symm (equiv hS hκ ha).target := by
  have hanti : AntilipschitzWith ((1-κ)⁻¹) (S.restrict (perturb H)) := by
    simpa only [ContinuousLinearEquiv.refl_symm,ContinuousLinearEquiv.coe_refl,
      ContinuousLinearMap.nnnorm_id,inv_one] using
      (ha : ApproximatesLinearOn (perturb H)
        (ContinuousLinearEquiv.refl ℂ E : E →L[ℂ] E) S κ).antilipschitz
          (f' := ContinuousLinearEquiv.refl ℂ E) (id_small hκ)
  exact lipschitzOnWith_iff_restrict.mpr (hanti.to_rightInvOn'
    (equiv hS hκ ha).mapsTo_symm (fun _ hy => (equiv hS hκ ha).right_inv hy))

theorem inverse_displacement {H : E → E} {S : Set E} {κ : ℝ≥0}
    (hS : IsOpen S) (hκ : κ<1)
    (ha : ApproximatesLinearOn (perturb H) (ContinuousLinearMap.id ℂ E) S κ)
    {B : ℝ} (hB : ∀ x∈S, ‖H x‖≤B) {y : E} (hy : y∈(equiv hS hκ ha).target) :
    ‖(equiv hS hκ ha).symm y-y‖≤B := by
  let x := (equiv hS hκ ha).symm y
  have hx : x∈S := (equiv hS hκ ha).map_target hy
  have hinv : x+H x=y := (equiv hS hκ ha).right_inv hy
  have he : x-y= -H x := by
    calc
      x-y=x-(x+H x) := congrArg (fun w => x-w) hinv.symm
      _ = -H x := by abel
  change ‖x-y‖≤B
  rw [he,norm_neg]
  exact hB x hx

end ABCFlow.NearIdentity

