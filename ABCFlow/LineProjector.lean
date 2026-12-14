/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.TorusDerivative

/-! A continuous, orientation-independent encoding of a one-dimensional
subspace by its Euclidean orthogonal projector. The ambient Space retains
its existing norm; the auxiliary sum of squares is used only to encode lines.
-/
set_option autoImplicit false
namespace ABCFlow.LineProjector
noncomputable section
open scoped BigOperators

abbrev Tensor := Fin 3 → Fin 3 → ℝ

def energy (v : Space) : ℝ := ∑ i, v i * v i
def tensor (v : Space) : Tensor := fun i j => v i * v j / energy v
def applyTensor (P : Tensor) (w : Space) : Space := fun i => ∑ j, P i j * w j

theorem energy_eq_zero (v : Space) : energy v = 0 ↔ v = 0 := by
  simp only [energy, Finset.sum_mul_self_eq_zero_iff, Finset.mem_univ, forall_const]
  exact ⟨fun h => funext h, fun h i => congrFun h i⟩

theorem energy_pos {v : Space} (hv : v ≠ 0) : 0 < energy v := by
  have hnonneg : 0 ≤ energy v := Finset.sum_nonneg fun i _ => mul_self_nonneg (v i)
  exact lt_of_le_of_ne hnonneg (Ne.symm ((energy_eq_zero v).not.mpr hv))

theorem energy_smul (r : ℝ) (v : Space) : energy (r • v) = r ^ 2 * energy v := by
  simp only [energy, Pi.smul_apply, smul_eq_mul, Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro i _
  ring

theorem tensor_smul (r : ℝ) (hr : r ≠ 0) (v : Space) : tensor (r • v) = tensor v := by
  funext i j
  simp only [tensor, Pi.smul_apply, smul_eq_mul, energy_smul]
  by_cases hv : energy v = 0
  · simp [hv]
  · field_simp

theorem tensor_continuous {X : Type*} [TopologicalSpace X]
    (v : X → Space) (hv : Continuous v) (hv0 : ∀ x, v x ≠ 0) :
    Continuous fun x => tensor (v x) := by
  have he : Continuous fun x => energy (v x) := by
    exact continuous_finsetSum _ fun i _ =>
      ((continuous_apply i).comp hv).mul ((continuous_apply i).comp hv)
  apply continuous_pi
  intro i
  apply continuous_pi
  intro j
  exact (((continuous_apply i).comp hv).mul ((continuous_apply j).comp hv)).div he
    (fun x => (energy_pos (hv0 x)).ne')

theorem applyTensor_tensor (v w : Space) :
    applyTensor (tensor v) w = ((∑ j, v j * w j) / energy v) • v := by
  funext i
  simp only [applyTensor, tensor, Pi.smul_apply, smul_eq_mul, Finset.sum_div, Finset.sum_mul]
  apply Finset.sum_congr rfl
  intro j _
  ring

theorem applyTensor_self {v : Space} (hv : v ≠ 0) : applyTensor (tensor v) v = v := by
  rw [applyTensor_tensor]
  change (energy v / energy v) • v = v
  rw [div_self (energy_pos hv).ne', one_smul]

theorem applyTensor_smul (P : Tensor) (r : ℝ) (w : Space) :
    applyTensor P (r • w) = r • applyTensor P w := by
  funext i
  simp only [applyTensor, Pi.smul_apply, smul_eq_mul, Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro j _
  ring

theorem range_applyTensor {v : Space} (hv : v ≠ 0) :
    Set.range (applyTensor (tensor v)) = (Submodule.span ℝ {v} : Set Space) := by
  ext w
  constructor
  · rintro ⟨u, rfl⟩
    rw [applyTensor_tensor]
    exact Submodule.smul_mem _ _ (Submodule.subset_span (Set.mem_singleton v))
  · intro hw
    obtain ⟨r, rfl⟩ := Submodule.mem_span_singleton.mp hw
    exact ⟨r • v, by rw [applyTensor_smul, applyTensor_self hv]⟩

theorem tensor_eq_iff_span_eq {u v : Space} (hu : u ≠ 0) (hv : v ≠ 0) :
    tensor u = tensor v ↔ Submodule.span ℝ {u} = Submodule.span ℝ {v} := by
  constructor
  · intro h
    apply SetLike.coe_injective
    rw [← range_applyTensor hu, ← range_applyTensor hv, h]
  · intro h
    have hu' : u ∈ Submodule.span ℝ {v} := h ▸ Submodule.subset_span (Set.mem_singleton u)
    obtain ⟨r, hr⟩ := Submodule.mem_span_singleton.mp hu'
    have hr0 : r ≠ 0 := by
      intro he
      apply hu
      simpa only [he, zero_smul] using hr.symm
    rw [← hr, tensor_smul r hr0]

end
end ABCFlow.LineProjector
