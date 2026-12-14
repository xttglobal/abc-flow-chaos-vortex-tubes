/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMStraightening
import ABCFlow.TrigInterval

/-! Kernel-checked positive flux on explicit rational boxes around both
recorded KAM cores. These are section boxes, not radii of invariant tubes;
existence of the periodic fixed points and validated return jets are not
asserted here.
-/

set_option autoImplicit false
set_option maxRecDepth 100000
set_option maxHeartbeats 4000000
noncomputable section

namespace ABCFlow.KAM

private def piCoarse : RationalInterval := ⟨314/100, 22/7⟩
private theorem piCoarse_mem : Real.pi ∈ piCoarse := by
  constructor <;> norm_num [piCoarse] <;> linarith [Real.pi_gt_d20, Real.pi_lt_d20]

def aBox : Core → RationalInterval
  | .i => ⟨-1/100, 1/100⟩
  | .ii => ⟨-3/5, -29/50⟩
def bBox : Core → RationalInterval
  | .i => ⟨19/50, 41/100⟩
  | .ii => ⟨31/50, 16/25⟩
def fluxBox (c : Core) : Set Plane := {u | u 0 ∈ aBox c ∧ u 1 ∈ bBox c}

/-- Exact binary64 fixed-point enclosure endpoints.
These are data; membership does not assert existence of a fixed point. -/
def recordedFixedA : Core → RationalInterval
  | .i => ⟨-1533260293356613 / 158456325028528675187087900672, 6043867553348215 / 633825300114114700748351602688⟩
  | .ii => ⟨-2648383939637133 / 4503599627370496, -2648383939613933 / 4503599627370496⟩
def recordedFixedB : Core → RationalInterval
  | .i => ⟨7050456708732225 / 18014398509481984, 7050456708732477 / 18014398509481984⟩
  | .ii => ⟨5639616993831101 / 9007199254740992, 5639616993955929 / 9007199254740992⟩
def recordedFixedBox (c : Core) : Set Plane :=
  {u | u 0 ∈ recordedFixedA c ∧ u 1 ∈ recordedFixedB c}

theorem recordedFixedBox_subset_fluxBox (c : Core) : recordedFixedBox c ⊆ fluxBox c := by
  intro u hu
  cases c <;> exact ⟨RationalInterval.mem_of_included (by decide +kernel) hu.1,
    RationalInterval.mem_of_included (by decide +kernel) hu.2⟩

private theorem arg_a_i {u : Plane} (hu : u ∈ fluxBox .i) :
    Real.pi * u 0 ∈ (⟨-4/100, 4/100⟩ : RationalInterval) :=
  RationalInterval.mem_of_included (by decide +kernel)
    (RationalInterval.mul_mem piCoarse_mem hu.1)
private theorem arg_b_i {u : Plane} (hu : u ∈ fluxBox .i) :
    Real.pi * u 1 ∈ (⟨119/100, 129/100⟩ : RationalInterval) :=
  RationalInterval.mem_of_included (by decide +kernel)
    (RationalInterval.mul_mem piCoarse_mem hu.2)
private theorem arg_a_ii {u : Plane} (hu : u ∈ fluxBox .ii) :
    Real.pi * u 0 ∈ (⟨-189/100, -182/100⟩ : RationalInterval) :=
  RationalInterval.mem_of_included (by decide +kernel)
    (RationalInterval.mul_mem piCoarse_mem hu.1)
private theorem arg_b_ii {u : Plane} (hu : u ∈ fluxBox .ii) :
    Real.pi * u 1 ∈ (⟨194/100, 202/100⟩ : RationalInterval) :=
  RationalInterval.mem_of_included (by decide +kernel)
    (RationalInterval.mul_mem piCoarse_mem hu.2)
private theorem arg_d_ii {u : Plane} (hu : u ∈ fluxBox .ii) :
    Real.pi * (sectionC + u 0 + u 1 - 2) ∈ (⟨-122/100, -109/100⟩ : RationalInterval) := by
  have hc : sectionC ∈ RationalInterval.point (1793108191637563 / 1125899906842624) := by
    simpa [sectionC] using RationalInterval.mem_point (1793108191637563 / 1125899906842624)
  have h := RationalInterval.mul_mem piCoarse_mem
    (RationalInterval.add_mem (RationalInterval.add_mem (RationalInterval.add_mem hc hu.1) hu.2)
      (RationalInterval.mem_point (-2)))
  have he := RationalInterval.mem_of_included
    (J := (⟨-122/100, -109/100⟩ : RationalInterval)) (by decide +kernel) h
  simpa only [Rat.cast_neg, Rat.cast_ofNat, sub_eq_add_neg] using he

/-- A conservative positive lower bound, on the entire first section box. -/
theorem density_i_lower {u : Plane} (hu : u ∈ fluxBox .i) : 1/2 < density .i u := by
  have hs := RationalInterval.mem_of_included
    (J := (⟨4/5, 2⟩ : RationalInterval)) (by decide +kernel)
    (TrigInterval.sin_mem 12 (arg_b_i hu))
  have hc := RationalInterval.mem_of_included
    (J := (⟨99/100, 2⟩ : RationalInterval)) (by decide +kernel)
    (TrigInterval.cos_mem 12 (arg_a_i hu))
  have hs' : (4:ℝ)/5 ≤ Real.sin (Real.pi * u 1) := by simpa only [Rat.cast_div, Rat.cast_ofNat] using hs.1
  have hc' : (99:ℝ)/100 ≤ Real.cos (Real.pi * u 0) := by simpa only [Rat.cast_div, Rat.cast_ofNat] using hc.1
  rw [density_i, lt_div_iff₀ Real.pi_pos]
  linarith [Real.pi_lt_d20]

/-- A conservative positive lower bound, on the entire tilted section box. -/
theorem density_ii_lower {u : Plane} (hu : u ∈ fluxBox .ii) : 1/3 < density .ii u := by
  have hsa := RationalInterval.mem_of_included
    (J := (⟨-2, -4/5⟩ : RationalInterval)) (by decide +kernel)
    (TrigInterval.sin_mem 12 (arg_a_ii hu))
  have hca := RationalInterval.mem_of_included
    (J := (⟨-2, -1/10⟩ : RationalInterval)) (by decide +kernel)
    (TrigInterval.cos_mem 12 (arg_a_ii hu))
  have hcb := RationalInterval.mem_of_included
    (J := (⟨-2, -1/4⟩ : RationalInterval)) (by decide +kernel)
    (TrigInterval.cos_mem 12 (arg_b_ii hu))
  have hsd := RationalInterval.mem_of_included
    (J := (⟨-2, -3/4⟩ : RationalInterval)) (by decide +kernel)
    (TrigInterval.sin_mem 12 (arg_d_ii hu))
  have hcd := RationalInterval.mem_of_included
    (J := (⟨3/10, 2⟩ : RationalInterval)) (by decide +kernel)
    (TrigInterval.cos_mem 12 (arg_d_ii hu))
  have hsa' : Real.sin (Real.pi * u 0) ≤ -(4:ℝ)/5 := by exact_mod_cast hsa.2
  have hca' : Real.cos (Real.pi * u 0) ≤ -(1:ℝ)/10 := by exact_mod_cast hca.2
  have hcb' : Real.cos (Real.pi * u 1) ≤ -(1:ℝ)/4 := by exact_mod_cast hcb.2
  have hsd' : Real.sin (Real.pi * (sectionC + u 0 + u 1 - 2)) ≤ -(3:ℝ)/4 := by exact_mod_cast hsd.2
  have hcd' : (3:ℝ)/10 ≤ Real.cos (Real.pi * (sectionC + u 0 + u 1 - 2)) := by simpa only [Rat.cast_div, Rat.cast_ofNat] using hcd.1
  have hs : Real.sin (Real.pi * (sectionC + u 0 + u 1 - 2)) =
      Real.sin (Real.pi * (sectionC + u 0 + u 1)) := by
    rw [mul_sub, mul_comm Real.pi 2, Real.sin_sub_two_pi]
  have hc : Real.cos (Real.pi * (sectionC + u 0 + u 1 - 2)) =
      Real.cos (Real.pi * (sectionC + u 0 + u 1)) := by
    rw [mul_sub, mul_comm Real.pi 2, Real.cos_sub_two_pi]
  rw [hs] at hsd'
  rw [hc] at hcd'
  rw [density_ii, lt_div_iff₀ Real.pi_pos]
  linarith [Real.sin_le_one (Real.pi * u 1), Real.pi_lt_d20]

theorem density_pos_on_fluxBox (c : Core) {u : Plane} (hu : u ∈ fluxBox c) :
    0 < density c u := by
  cases c
  · linarith [density_i_lower hu]
  · linarith [density_ii_lower hu]

theorem normal_field_ne_zero_on_fluxBox (c : Core) {u : Plane} (hu : u ∈ fluxBox c) :
    normal c (scaledField (chart c u)) ≠ 0 := by
  intro he
  have hp := density_pos_on_fluxBox c hu
  rw [density_eq_normal, he, mul_zero] at hp
  exact (lt_irrefl 0) hp

theorem localInverse_on_fluxBox (c : Core) (a₀ : ℝ) {u : Plane} (hu : u ∈ fluxBox c) :
    ∃ g : OpenPartialHomeomorph Plane Plane, (g : Plane → Plane) = straighten c a₀ ∧
      u ∈ g.source ∧ AnalyticAt ℝ g.symm (straighten c a₀ u) :=
  straighten_localInverse c a₀ u (density_pos_on_fluxBox c hu)

end ABCFlow.KAM

