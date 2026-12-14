/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.HyperbolicHalfFaces
import ABCFlow.HyperbolicHalfFloquet

/-! One unconditional historical orbit witness carries the exact event, least
physical period, primitive deck displacement, and actual full monodromy spectrum.
Uniqueness on the larger original shooting interval is a separate consumer. -/
set_option autoImplicit false
noncomputable section
namespace ABCFlow.HyperbolicHalf
open Set HyperbolicOrbit

def clamp (u : ℝ) : ℝ := max (-1) (min 1 u)
theorem clamp_mem (u : ℝ) : clamp u ∈ Icc (-1 : ℝ) 1 :=
  ⟨le_max_left _ _,max_le (by norm_num) (min_le_left _ _)⟩
theorem clamp_eq {u : ℝ} (hu : u ∈ Icc (-1 : ℝ) 1) : clamp u=u := by
  simp [clamp,min_eq_right hu.2,max_eq_right hu.1]
@[fun_prop] theorem clamp_continuous : Continuous clamp := by unfold clamp; fun_prop

theorem exists_continuous_narrow_hit :
    ∃ τ : ℝ → ℝ, Continuous τ ∧ ∀ u,
      τ u ∈ Icc ((centerTime : ℝ)-delta) ((centerTime : ℝ)+delta) ∧
      event (coverFlow (τ u) (source (clamp u)))=level := by
  let a : ℝ := centerTime-delta
  let b : ℝ := centerTime+delta
  have hex (u : ℝ) := crossing (clamp u) (clamp_mem u)
  let τ : ℝ → Icc a b := fun u => ⟨(hex u).choose,(hex u).choose_spec.1.1⟩
  have hc : Continuous (fun u => source (clamp u)) := source_continuous.comp clamp_continuous
  have hτ : Continuous τ := by
    apply continuous_of_unique_compact_root
      (fun p : ℝ × Icc a b => event (coverFlow p.2 (source (clamp p.1))))
      (event.continuous.comp (coverFlow.cont'.comp
        ((continuous_subtype_val.comp continuous_snd).prodMk (hc.comp continuous_fst))))
      level τ (fun u => (hex u).choose_spec.1.2)
    intro u t ht
    exact Subtype.ext ((hex u).choose_spec.2 t ⟨t.property,ht⟩)
  exact ⟨fun u => τ u,continuous_subtype_val.comp hτ,
    fun u => ⟨(τ u).property,(hex u).choose_spec.1.2⟩⟩

theorem narrow_root :
    ∃ u ∈ Icc (-1 : ℝ) 1, ∃ t ∈ Icc ((centerTime : ℝ)-delta) ((centerTime : ℝ)+delta),
      event (coverFlow t (source u))=level ∧
      coverFlow t (source u) 0+3*Real.pi/4=0 := by
  obtain ⟨τ,hτ,hhit⟩ := exists_continuous_narrow_hit
  let g : ℝ → ℝ := fun u => coverFlow (τ u) (source (clamp u)) 0+3*Real.pi/4
  have hg : Continuous g := by
    apply Continuous.add _ continuous_const
    exact (continuous_apply 0).comp (coverFlow.cont'.comp
      (hτ.prodMk (source_continuous.comp clamp_continuous)))
  have hl : g (-1) ≤ 0 := by
    have h := lower_face_negative (τ (-1)) (hhit (-1)).1
      (by simpa only [clamp_eq (show (-1 : ℝ) ∈ Icc (-1 : ℝ) 1 by norm_num)] using (hhit (-1)).2)
    simpa only [g,clamp_eq (show (-1 : ℝ) ∈ Icc (-1 : ℝ) 1 by norm_num)] using h.le
  have hr : 0 ≤ g 1 := by
    have h := upper_face_positive (τ 1) (hhit 1).1
      (by simpa only [clamp_eq (show (1 : ℝ) ∈ Icc (-1 : ℝ) 1 by norm_num)] using (hhit 1).2)
    simpa only [g,clamp_eq (show (1 : ℝ) ∈ Icc (-1 : ℝ) 1 by norm_num)] using h.le
  obtain ⟨u,hu,hzero⟩ := intermediate_value_Icc (show (-1 : ℝ) ≤ 1 by norm_num)
    hg.continuousOn (show (0 : ℝ) ∈ Icc (g (-1)) (g 1) from ⟨hl,hr⟩)
  refine ⟨u,hu,τ u,(hhit u).1,?_,?_⟩
  · simpa only [clamp_eq hu] using (hhit u).2
  · simpa only [g,clamp_eq hu] using hzero

theorem narrow_parameter_root :
    ∃ a ∈ Icc ((sourceMid : ℝ)-sourceRadius) ((sourceMid : ℝ)+sourceRadius),
      ∃ t ∈ Icc ((centerTime : ℝ)-delta) ((centerTime : ℝ)+delta),
        event (coverFlow t (physicalStart a))=level ∧
        coverFlow t (physicalStart a) 0+3*Real.pi/4=0 := by
  obtain ⟨u,hu,t,ht,he,hzero⟩ := narrow_root
  have hr : (0 : ℝ) ≤ sourceRadius := by norm_num [sourceRadius]
  refine ⟨parameter u,?_,t,ht,he,hzero⟩
  constructor <;> dsimp [parameter] <;> nlinarith [hu.1,hu.2]

theorem certified_hyperbolic_orbit :
    ∃ a ∈ parameterBox, ∃ T ∈ (⟨1582797345328/100000000000,
      1582797345334/100000000000⟩ : RationalInterval),
      event (coverFlow (T/2) (physicalStart a))=level ∧
      coverFlow (T/2) (physicalStart a) 0+3*Real.pi/4=0 ∧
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
  obtain ⟨u,hu,t,ht,he,hzero⟩ := narrow_root
  obtain ⟨hx,hyz⟩ := half_hit_of_zero (parameter u) t he hzero
  have ht0 : 0<t := by
    have h : (0 : ℝ)<(centerTime : ℝ)-delta := by norm_num [centerTime,delta]
    exact h.trans_le ht.1
  refine ⟨parameter u,parameter_mem u hu,2*t,period_mem u hu t ht he,
    ?_,?_,
    physical_closes (parameter u) t hx hyz,
    least_period_of_half_hit (parameter u) t ht0 hx hyz,?_⟩
  · simpa only [source,show 2*t/2=t by ring] using! he
  · simpa only [source,show 2*t/2=t by ring] using! hzero
  · exact actual_multipliers u hu t ht he hx hyz

end ABCFlow.HyperbolicHalf
