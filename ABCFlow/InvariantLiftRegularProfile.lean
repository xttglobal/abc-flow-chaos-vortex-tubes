/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.InvariantLiftRadialGraph
import ABCFlow.ProfileConjugacyClosure

/-! Input-phase normalization of an actual invariant lift. The global profile
reconstructs the same curve and preserves the original complex map exactly.
Radial bounds use the actual center and displacement, independently of schedule. -/
set_option autoImplicit false
noncomputable section
open scoped NNReal

namespace ABCFlow.Moser
open RealPair

variable {K : ℂ → ℂ} {ω : ℝ} {F : (ℂ × ℂ) → ℂ × ℂ} {D : Set (ℂ × ℂ)}
variable (L : AnalyticInvariantLift K ω F D)

local instance : Fact (0 < 2 * Real.pi) := ⟨mul_pos (by norm_num) Real.pi_pos⟩

theorem AnalyticInvariantLift.angular_trace_lipschitz : LipschitzWith (3/2) L.angularTrace := by
  apply lipschitzWith_iff_norm_sub_le.mpr
  intro u v
  have hl := lipschitzWith_iff_norm_sub_le.mp L.angular_displacement_lipschitz u v
  simp only [NNReal.coe_div,NNReal.coe_one,NNReal.coe_ofNat,Real.norm_eq_abs] at hl ⊢
  have he : L.angularTrace u-L.angularTrace v=
      (u-v)+((L.angularTrace u-u)-(L.angularTrace v-v)) := by ring
  rw [he]
  have hh := abs_add_le (u-v) ((L.angularTrace u-u)-(L.angularTrace v-v))
  linarith

theorem AnalyticInvariantLift.angular_trace_order_lower {u v : ℝ} (huv : u ≤ v) :
    (v-u)/2 ≤ L.angularTrace v-L.angularTrace u := by
  have hh := lipschitzWith_iff_norm_sub_le.mp L.angular_displacement_lipschitz v u
  simp only [NNReal.coe_div,NNReal.coe_one,NNReal.coe_ofNat,Real.norm_eq_abs] at hh
  have hl := (abs_le.mp hh).1
  rw [abs_of_nonneg (sub_nonneg.mpr huv)] at hl
  linarith

def AnalyticInvariantLift.normalizedParam (u : ℝ) : ℝ × ℝ :=
  (L.angularTrace (u+L.angleOrderIso.symm 0),L.radialTrace (u+L.angleOrderIso.symm 0))

theorem AnalyticInvariantLift.normalized_param_lipschitz :
    LipschitzWith (3/2) L.normalizedParam := by
  have hshift : LipschitzWith 1 (fun u : ℝ => u+L.angleOrderIso.symm 0) := by
    apply lipschitzWith_iff_dist_le_mul.mpr
    intro u v
    simp only [NNReal.coe_one,one_mul,Real.dist_eq,add_sub_add_right_eq_sub,le_refl]
  have hh := (L.angular_trace_lipschitz.prodMk L.radial_trace_lipschitz).comp hshift
  have hmax : (1/2 : ℝ≥0) ≤ 3/2 := by
    apply NNReal.coe_le_coe.mp
    norm_num only [NNReal.coe_div,NNReal.coe_one,NNReal.coe_ofNat]
  rw [max_eq_left hmax,mul_one] at hh
  exact hh

def AnalyticInvariantLift.normalizedProfile : NormalizedProfiles.Profile (2*Real.pi) :=
  ⟨fun u => L.normalizedParam u,L.normalized_param_lipschitz.continuous.comp continuous_subtype_val⟩

theorem AnalyticInvariantLift.normalized_profile_mem {m M : ℝ}
    (hm : m ≤ L.center-L.displacement) (hM : L.center+L.displacement ≤ M) :
    L.normalizedProfile ∈ NormalizedProfiles.envelope
      (Fact.out : 0 < 2*Real.pi).le m M := by
  let u₀ := L.angleOrderIso.symm 0
  have hz : L.angularTrace u₀=0 := by
    rw [← L.angle_order_iso_apply]
    exact L.angleOrderIso.apply_symm_apply 0
  refine ⟨?_,?_,?_,?_,?_,?_,?_⟩
  · change L.angularTrace (0+u₀)=0
    simpa only [zero_add] using hz
  · change L.angularTrace (2*Real.pi+u₀)=2*Real.pi
    rw [add_comm,(L.traces_deck u₀).1,hz,zero_add]
  · change L.radialTrace (0+u₀)=L.radialTrace (2*Real.pi+u₀)
    rw [zero_add,add_comm,(L.traces_deck u₀).2]
  · intro u
    have hb := L.radial_bounds ((u : ℝ)+u₀)
    exact ⟨hm.trans hb.1,hb.2.trans hM⟩
  · have hh := L.normalized_param_lipschitz.comp
      (LipschitzWith.subtype_val (Set.Icc (0 : ℝ) (2*Real.pi)))
    change LipschitzWith (3/2) (fun u : Set.Icc (0 : ℝ) (2*Real.pi) => L.normalizedParam u)
    simpa only [mul_one,Function.comp_def] using hh
  · intro u v huv
    have hshift : (u : ℝ)+u₀ ≤ (v : ℝ)+u₀ := by linarith [show (u : ℝ) ≤ (v : ℝ) from huv]
    have hh := L.angular_trace_order_lower hshift
    change ((v : ℝ)-(u : ℝ))/2 ≤ L.angularTrace ((v : ℝ)+u₀)-L.angularTrace ((u : ℝ)+u₀)
    simpa only [add_sub_add_right_eq_sub] using hh
  · apply lipschitzWith_iff_dist_le_mul.mpr
    intro u v
    have hh := L.radial_trace_lipschitz.dist_le_mul ((u : ℝ)+u₀) ((v : ℝ)+u₀)
    change dist (L.radialTrace ((u : ℝ)+u₀)) (L.radialTrace ((v : ℝ)+u₀)) ≤
      ((1/2 : ℝ≥0) : ℝ)*dist u v
    simpa only [Real.dist_eq,add_sub_add_right_eq_sub,Subtype.dist_eq] using hh

theorem AnalyticInvariantLift.normalized_param_deck (u : ℝ) :
    L.normalizedParam (u+2*Real.pi)=L.normalizedParam u+(2*Real.pi,0) := by
  have he : u+2*Real.pi+L.angleOrderIso.symm 0=(u+L.angleOrderIso.symm 0)+2*Real.pi := by ring
  apply Prod.ext
  · change L.angularTrace (u+2*Real.pi+L.angleOrderIso.symm 0)=
      L.angularTrace (u+L.angleOrderIso.symm 0)+2*Real.pi
    rw [he]
    exact (L.traces_deck _).1
  · change L.radialTrace (u+2*Real.pi+L.angleOrderIso.symm 0)=
      L.radialTrace (u+L.angleOrderIso.symm 0)+0
    rw [he,add_zero]
    exact (L.traces_deck _).2

theorem AnalyticInvariantLift.reconstruct_normalized_eq (u : ℝ) :
    NormalizedProfiles.reconstruct L.normalizedProfile u=L.normalizedParam u :=
  NormalizedProfiles.reconstruct_eq_global L.normalizedProfile L.normalizedParam
    L.normalized_param_deck (fun _ => rfl) u

theorem AnalyticInvariantLift.reconstructed_normalized_lipschitz :
    LipschitzWith (1/2) (fun u => (NormalizedProfiles.reconstruct L.normalizedProfile u).1-u) ∧
    LipschitzWith (1/2) (fun u => (NormalizedProfiles.reconstruct L.normalizedProfile u).2) := by
  constructor
  · apply lipschitzWith_iff_norm_sub_le.mpr
    intro u v
    simp only [L.reconstruct_normalized_eq,normalizedParam,
      NNReal.coe_div,NNReal.coe_one,NNReal.coe_ofNat,Real.norm_eq_abs]
    have he : (L.angularTrace (u+L.angleOrderIso.symm 0)-u)-
        (L.angularTrace (v+L.angleOrderIso.symm 0)-v)=
        (L.angularTrace (u+L.angleOrderIso.symm 0)-(u+L.angleOrderIso.symm 0))-
        (L.angularTrace (v+L.angleOrderIso.symm 0)-(v+L.angleOrderIso.symm 0)) := by ring
    rw [he]
    simpa only [NNReal.coe_div,NNReal.coe_one,NNReal.coe_ofNat,Real.norm_eq_abs,
      add_sub_add_right_eq_sub] using lipschitzWith_iff_norm_sub_le.mp
        L.angular_displacement_lipschitz (u+L.angleOrderIso.symm 0) (v+L.angleOrderIso.symm 0)
  · apply lipschitzWith_iff_dist_le_mul.mpr
    intro u v
    simp only [L.reconstruct_normalized_eq,normalizedParam]
    simpa only [Real.dist_eq,add_sub_add_right_eq_sub] using
      L.radial_trace_lipschitz.dist_le_mul (u+L.angleOrderIso.symm 0) (v+L.angleOrderIso.symm 0)

def AnalyticInvariantLift.asRegular {m M : ℝ}
    (hm : m ≤ L.center-L.displacement) (hM : L.center+L.displacement ≤ M) :
    NormalizedProfiles.regular (T := 2*Real.pi) m M :=
  ⟨L.normalizedProfile,L.normalized_profile_mem hm hM,L.reconstructed_normalized_lipschitz⟩

theorem AnalyticInvariantLift.regular_profile_angle {m M : ℝ}
    (hm : m ≤ L.center-L.displacement) (hM : L.center+L.displacement ≤ M) (u : ℝ) :
    NormalizedProfiles.profileAngleIso (L.asRegular hm hM) u=
      L.angleOrderIso (u+L.angleOrderIso.symm 0) := by
  rw [NormalizedProfiles.profile_angle_apply]
  change (NormalizedProfiles.reconstruct L.normalizedProfile u).1=_
  rw [L.reconstruct_normalized_eq,L.angle_order_iso_apply]
  rfl

theorem AnalyticInvariantLift.regular_profile_radius {m M : ℝ}
    (hm : m ≤ L.center-L.displacement) (hM : L.center+L.displacement ≤ M) (θ : ℝ) :
    NormalizedProfiles.profileRadius (L.asRegular hm hM) θ=L.graphRadiusReal θ := by
  have hinv : (NormalizedProfiles.profileAngleIso (L.asRegular hm hM)).symm θ+
      L.angleOrderIso.symm 0=L.angleOrderIso.symm θ := by
    apply L.angleOrderIso.injective
    rw [← L.regular_profile_angle hm hM,OrderIso.apply_symm_apply,OrderIso.apply_symm_apply]
  change (NormalizedProfiles.reconstruct L.normalizedProfile
    ((NormalizedProfiles.profileAngleIso (L.asRegular hm hM)).symm θ)).2=
      L.radialTrace (L.angleOrderIso.symm θ)
  rw [L.reconstruct_normalized_eq]
  change L.radialTrace ((NormalizedProfiles.profileAngleIso (L.asRegular hm hM)).symm θ+
    L.angleOrderIso.symm 0)=L.radialTrace (L.angleOrderIso.symm θ)
  rw [hinv]

theorem AnalyticInvariantLift.normalized_complex_eq (u : ℝ) :
    NormalizedProfiles.complexReconstruct L.normalizedProfile u=
      L.curve ((u+L.angleOrderIso.symm 0 : ℝ) : ℂ) := by
  unfold NormalizedProfiles.complexReconstruct
  rw [L.reconstruct_normalized_eq,eq_realPart (L.real (u+L.angleOrderIso.symm 0))]
  rfl

theorem AnalyticInvariantLift.regular_profile_conjugacy {m M : ℝ}
    (hm : m ≤ L.center-L.displacement) (hM : L.center+L.displacement ≤ M) :
    (L.asRegular hm hM,ω) ∈ NormalizedProfiles.conjugacies F := by
  intro u
  change F (NormalizedProfiles.complexReconstruct L.normalizedProfile u)=
    NormalizedProfiles.complexReconstruct L.normalizedProfile (u+ω)
  rw [L.normalized_complex_eq,L.normalized_complex_eq,L.conjugacy]
  congr 2
  ring

end ABCFlow.Moser

