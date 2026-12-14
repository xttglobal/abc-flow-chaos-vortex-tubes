/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Topology.Instances.AddCircle.DenseSubgroup
import Mathlib.Topology.Algebra.Group.SubmonoidClosure
import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import Mathlib.Topology.DenseEmbedding

/-! Dense forward irrational circle rotations force a continuous invariant
circle into any closed forward-invariant set it meets. No regularity or
injectivity of the ambient map is required. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.RotationDynamics

theorem circle_rotation_dense {ω : ℝ} (hω : Irrational (ω/(2*Real.pi))) (w : Circle) :
    DenseRange (fun n : ℕ => w*(Circle.exp ω)^n) := by
  letI : Fact (0<2*Real.pi) := ⟨mul_pos (by norm_num) Real.pi_pos⟩
  have hd : DenseRange (fun n : ℕ => n • (ω : AddCircle (2*Real.pi))) :=
    denseRange_zsmul_iff_nsmul.mp (AddCircle.denseRange_zsmul_coe_iff.mpr hω)
  have he (n : ℕ) : AddCircle.homeomorphCircle' (n • (ω : AddCircle (2*Real.pi)))=
      (Circle.exp ω)^n := by
    rw [← AddCircle.coe_nsmul,AddCircle.homeomorphCircle'_apply_mk]
    induction n with
    | zero => simp only [zero_nsmul,Circle.exp_zero,pow_zero]
    | succ n ih => rw [succ_nsmul,Circle.exp_add,ih,pow_succ]
  have hp : DenseRange (fun n : ℕ => (Circle.exp ω)^n) := by
    have hh := AddCircle.homeomorphCircle'.surjective.denseRange.comp hd
      AddCircle.homeomorphCircle'.continuous
    simpa only [Function.comp_def,he] using hh
  exact (Homeomorph.mulLeft w).surjective.denseRange.comp hp (Homeomorph.mulLeft w).continuous

theorem invariant_range_subset_of_dense_orbit {X : Type*} [TopologicalSpace X]
    {φ : Circle → X} {K : X → X} {r w : Circle} {S : Set X}
    (hφ : Continuous φ) (hc : ∀ v, K (φ v)=φ (v*r))
    (hd : DenseRange (fun n : ℕ => w*r^n))
    (hS : IsClosed S) (hforward : Set.MapsTo K S S) (hw : φ w∈S) :
    Set.range φ⊆S := by
  have horbit (n : ℕ) : φ (w*r^n)∈S := by
    induction n with
    | zero => simpa using hw
    | succ n ih =>
      have hh := hforward ih
      rw [hc] at hh
      simpa only [pow_succ,mul_assoc] using hh
  rintro _ ⟨v,rfl⟩
  exact hd.induction_on v (hS.preimage hφ) horbit

theorem invariant_range_subset_of_irrational_rotation {X : Type*} [TopologicalSpace X]
    {φ : Circle → X} {K : X → X} {ω : ℝ} {S : Set X}
    (hφ : Continuous φ) (hc : ∀ v, K (φ v)=φ (v*Circle.exp ω))
    (hω : Irrational (ω/(2*Real.pi))) (hS : IsClosed S)
    (hforward : Set.MapsTo K S S) (hmeet : (Set.range φ∩S).Nonempty) :
    Set.range φ⊆S := by
  obtain ⟨_,⟨w,rfl⟩,hw⟩ := hmeet
  exact invariant_range_subset_of_dense_orbit hφ hc (circle_rotation_dense hω w) hS hforward hw

end ABCFlow.RotationDynamics

