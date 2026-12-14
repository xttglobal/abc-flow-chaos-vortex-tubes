/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.HyperbolicWideFirstCrossing
import ABCFlow.HyperbolicCertifiedOrbit

/-! Exactly one zero of the actual first-crossing shooting function on the
 original retained binary64 interval, with the same physical periodic orbit. -/
set_option autoImplicit false
noncomputable section
namespace ABCFlow.HyperbolicWide
open Set HyperbolicOrbit

theorem narrow_source_subset {a : ℝ}
    (ha : a ∈ Icc ((HyperbolicHalf.sourceMid : ℝ)-HyperbolicHalf.sourceRadius)
      ((HyperbolicHalf.sourceMid : ℝ)+HyperbolicHalf.sourceRadius)) : a ∈ domain := by
  change (sourceInterval.lo : ℝ) ≤ a ∧ a ≤ (sourceInterval.hi : ℝ)
  norm_num [sourceInterval,HyperbolicHalf.sourceMid,HyperbolicHalf.sourceRadius] at ha ⊢
  constructor <;> linarith [ha.1,ha.2]

theorem narrow_window_subset {t : ℝ}
    (ht : t ∈ Icc ((HyperbolicHalf.centerTime : ℝ)-HyperbolicHalf.delta)
      ((HyperbolicHalf.centerTime : ℝ)+HyperbolicHalf.delta)) : t ∈ timeWindow := by
  change (centerTime : ℝ)-delta ≤ t ∧ t ≤ (centerTime : ℝ)+delta
  norm_num [centerTime,delta,HyperbolicHalf.centerTime,HyperbolicHalf.delta] at ht ⊢
  constructor <;> linarith [ht.1,ht.2]

theorem original_shooting_unique : ∃! a, a ∈ domain ∧ residual hit a=0 := by
  obtain ⟨a,ha,t,ht,he,hzero⟩ := HyperbolicHalf.narrow_parameter_root
  have hA := narrow_source_subset ha
  have hT := hit_unique a hA t (narrow_window_subset ht) he
  have hz : residual hit a=0 := by
    unfold HyperbolicOrbit.residual
    rw [← hT]
    exact hzero
  exact ⟨a,⟨hA,hz⟩,fun b hb => zero_unique hb.1 hA hb.2 hz⟩

/-- The actual first-crossing root yields the same primitive physical orbit. -/
theorem unique_root_periodic (a : ℝ) (ha : a ∈ domain) (hz : residual hit a=0) :
    coverFlow (2*hit a) (physicalStart a)=physicalStart a+deck winding ∧
    IsLeast {s : ℝ | 0<s ∧ torusFlow s (project (physicalStart a))=
      project (physicalStart a)} (2*hit a) := by
  obtain ⟨hx,hyz⟩ := half_hit_of_zero a (hit a) (hit_spec a ha).2 hz
  exact ⟨physical_closes a (hit a) hx hyz,
    least_period_of_half_hit a (hit a) (hit_pos a ha) hx hyz⟩

theorem literal_original_interval_unique :
    ∃! a : ℝ,
      a ∈ Icc ((8046839657889803 : ℝ)/18014398509481984)
        ((2012610634397925 : ℝ)/4503599627370496) ∧
      coverFlow (hit a) (physicalStart a) 0+3*Real.pi/4=0 := by
  simpa only [domain,sourceInterval,RationalInterval.lo,RationalInterval.hi,
    Rat.cast_div,Rat.cast_ofNat,HyperbolicOrbit.residual] using original_shooting_unique

/-- The unique original-domain zero is the very same narrow orbit carrying
the primitive period and the spectrum of its actual three-dimensional monodromy. -/
theorem original_unique_hyperbolic_orbit :
    ∃ a ∈ domain, residual hit a=0 ∧
      field (physicalStart a) ≠ 0 ∧
      (∀ b ∈ domain, residual hit b=0 → b=a) ∧
      a ∈ HyperbolicHalf.parameterBox ∧
      ∃ T ∈ (⟨1582797345328/100000000000,
        1582797345334/100000000000⟩ : RationalInterval),
        T=2*hit a ∧
        coverFlow T (physicalStart a)=physicalStart a+deck winding ∧
        IsLeast {s : ℝ | 0<s ∧ torusFlow s (project (physicalStart a))=
          project (physicalStart a)} T ∧
        ∃ v w : ℝ,
          v ∈ Icc HyperbolicFloquetIntervals.unstableLower HyperbolicFloquetIntervals.unstableUpper ∧
          w ∈ Icc HyperbolicFloquetIntervals.stableLower HyperbolicFloquetIntervals.stableUpper ∧
          1<v ∧ 0<w ∧ w<1 ∧ w=v⁻¹ ∧
          ∀ z : ℂ, Module.End.HasEigenvalue
            (((LinearMap.toMatrix' (flowDerivative T (physicalStart a)).toLinearMap).map
              Complex.ofReal).toLin') z ↔ z=1 ∨ z=(v : ℂ) ∨ z=(w : ℂ) := by
  obtain ⟨a,ha,T,hT,he,hzero,hclose,hleast,hfloquet⟩ :=
    HyperbolicHalf.certified_hyperbolic_orbit
  have hA : a ∈ domain := by
    change (sourceInterval.lo : ℝ) ≤ a ∧ a ≤ (sourceInterval.hi : ℝ)
    change (HyperbolicHalf.parameterBox.lo : ℝ) ≤ a ∧
      a ≤ (HyperbolicHalf.parameterBox.hi : ℝ) at ha
    norm_num [sourceInterval,HyperbolicHalf.parameterBox] at ha ⊢
    constructor <;> linarith [ha.1,ha.2]
  have ht : T/2 ∈ timeWindow := by
    change (centerTime : ℝ)-delta ≤ T/2 ∧ T/2 ≤ (centerTime : ℝ)+delta
    change (((1582797345328/100000000000 : ℚ) : ℝ) ≤ T ∧
      T ≤ ((1582797345334/100000000000 : ℚ) : ℝ)) at hT
    norm_num [centerTime,delta] at hT ⊢
    constructor <;> linarith [hT.1,hT.2]
  have hh := hit_unique a hA (T/2) ht he
  have hz : residual hit a=0 := by
    unfold HyperbolicOrbit.residual
    rw [← hh]
    exact hzero
  have hn : field (physicalStart a) ≠ 0 := by
    intro hf
    have hs := whole_speed a hA 0
      (show (0 : ℝ) ∈ Icc 0 ((centerTime : ℝ)+delta) from
        ⟨le_refl _,(hit_pos a hA).le.trans (hit_spec a hA).1.2⟩)
    simp only [Flow.map_zero_apply,hf,map_zero] at hs
    exact (not_le_of_gt (Rat.cast_pos.mpr speedLower_pos)) hs
  exact ⟨a,hA,hz,hn,fun b hb hzb => zero_unique hb hA hzb hz,ha,
    T,hT,by linarith,hclose,hleast,hfloquet⟩

end ABCFlow.HyperbolicWide
