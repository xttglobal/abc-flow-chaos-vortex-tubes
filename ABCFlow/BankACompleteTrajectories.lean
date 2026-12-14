/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.BankAExact
import ABCFlow.CoverFlow
import Mathlib.Analysis.SpecialFunctions.Trigonometric.ArctanDeriv
import Mathlib.Topology.Order.IntermediateValue

/-! Explicit complete physical-time trajectories for both representative
Bank A arcs. No invariant manifold or numerical angle bound is assumed. -/
set_option autoImplicit false
noncomputable section
open Filter Set
open scoped Topology

namespace ABCFlow.BankA

def rate : ℝ := Real.sqrt 2 / 2

theorem rate_pos : 0 < rate := by
  unfold rate
  positivity

def parameter (ε t : ℝ) : ℝ :=
  Real.pi + 2 * Real.arctan (ε * Real.exp (-rate * t) - 1)

def trajectory (ε t : ℝ) : Space := arc (parameter ε t)

private theorem speed_arctan (z : ℝ) :
    speed (Real.pi + 2 * Real.arctan z) =
      -(Real.sqrt 2) * (z + 1) / (1 + z ^ 2) := by
  have hp : 0 < 1 + z ^ 2 := by positivity
  have hs : Real.sqrt (1 + z ^ 2) ≠ 0 := ne_of_gt (Real.sqrt_pos.2 hp)
  have hsq := Real.sq_sqrt hp.le
  rw [speed, show Real.pi + 2 * Real.arctan z + Real.pi / 4 =
      (2 * Real.arctan z + Real.pi / 4) + Real.pi by ring,
    Real.sin_add_pi, Real.sin_add, Real.sin_pi_div_four, Real.cos_pi_div_four,
    Real.sin_two_mul, Real.cos_two_mul, Real.sin_arctan, Real.cos_arctan]
  field_simp [hs, ne_of_gt hp]
  ring_nf
  simp only [hsq]
  ring

theorem parameter_hasDerivAt (ε t : ℝ) :
    HasDerivAt (parameter ε) (speed (parameter ε t)) t := by
  have he := (((hasDerivAt_id t).const_mul (-rate)).exp.const_mul ε).sub_const 1
  have h := (he.arctan.const_mul 2).const_add Real.pi
  have hvalue :
      2 * (1 / (1 + (ε * Real.exp (-rate * t) - 1) ^ 2) *
        (ε * (Real.exp (-rate * t) * (-rate)))) = speed (parameter ε t) := by
    rw [ABCFlow.BankA.parameter, speed_arctan]
    dsimp [rate]
    ring
  rw [← hvalue]
  convert! h using 1 <;> simp [ABCFlow.BankA.parameter]

theorem trajectory_hasDerivAt (ε t : ℝ) :
    HasDerivAt (trajectory ε) (field (trajectory ε t)) t := by
  rw [trajectory, field_arc]
  apply hasDerivAt_pi.mpr
  intro i
  fin_cases i
  · simpa [trajectory, arc, direction] using
      (parameter_hasDerivAt ε t).const_add (3 * Real.pi / 4)
  · simpa [trajectory, arc, direction] using
      (hasDerivAt_const t (3 * Real.pi / 4))
  · simpa [trajectory, arc, direction] using
      (parameter_hasDerivAt ε t).const_sub (3 * Real.pi / 4)

theorem trajectory_eq_coverFlow (ε t : ℝ) :
    trajectory ε t = coverFlow t (trajectory ε 0) :=
  congrFun (coverFlow_unique (trajectory ε 0) (trajectory_hasDerivAt ε) rfl) t

theorem parameter_continuous (ε : ℝ) : Continuous (parameter ε) :=
  continuous_iff_continuousAt.mpr fun t => (parameter_hasDerivAt ε t).continuousAt

theorem parameter_injective {ε : ℝ} (hε : ε ≠ 0) :
    Function.Injective (parameter ε) := by
  intro s t h
  have ha : Real.arctan (ε * Real.exp (-rate * s) - 1) =
      Real.arctan (ε * Real.exp (-rate * t) - 1) := by
    dsimp [parameter] at h
    linarith
  have he : Real.exp (-rate * s) = Real.exp (-rate * t) := by
    apply mul_left_cancel₀ hε
    linarith [Real.arctan_injective ha]
  have hr := Real.exp_injective he
  exact mul_left_cancel₀ (neg_ne_zero.mpr (ne_of_gt rate_pos)) hr

theorem short_parameter_mem (t : ℝ) : parameter (-1) t ∈ Ioo 0 (Real.pi / 2) := by
  have hlo := (Real.arctan_mem_Ioo (-Real.exp (-rate * t) - 1)).1
  have hhi := Real.arctan_strictMono
    (show -Real.exp (-rate * t) - 1 < -1 by linarith [Real.exp_pos (-rate * t)])
  rw [Real.arctan_neg, Real.arctan_one] at hhi
  change 0 < Real.pi + 2 * Real.arctan ((-1) * Real.exp (-rate * t) - 1) ∧
    Real.pi + 2 * Real.arctan ((-1) * Real.exp (-rate * t) - 1) < Real.pi / 2
  simp only [neg_one_mul]
  constructor <;> linarith

theorem long_parameter_mem (t : ℝ) :
    parameter 1 t ∈ Ioo (Real.pi / 2) (2 * Real.pi) := by
  have hhi := (Real.arctan_mem_Ioo (Real.exp (-rate * t) - 1)).2
  have hlo := Real.arctan_strictMono
    (show (-1 : ℝ) < Real.exp (-rate * t) - 1 by linarith [Real.exp_pos (-rate * t)])
  rw [Real.arctan_neg, Real.arctan_one] at hlo
  dsimp [parameter]
  simp only [one_mul]
  constructor <;> linarith

private theorem exp_rate_atTop :
    Tendsto (fun t : ℝ => Real.exp (-rate * t)) atTop (𝓝 0) :=
  Real.tendsto_exp_atBot.comp
    (Filter.Tendsto.const_mul_atTop_of_neg (neg_lt_zero.mpr rate_pos) tendsto_id)

private theorem exp_rate_atBot :
    Tendsto (fun t : ℝ => Real.exp (-rate * t)) atBot atTop :=
  Real.tendsto_exp_atTop.comp
    (Filter.Tendsto.const_mul_atBot_of_neg (neg_lt_zero.mpr rate_pos) tendsto_id)

theorem parameter_atTop (ε : ℝ) :
    Tendsto (parameter ε) atTop (𝓝 (Real.pi / 2)) := by
  have hz : Tendsto (fun t : ℝ => ε * Real.exp (-rate * t) - 1) atTop (𝓝 (-1)) := by
    simpa using (exp_rate_atTop.const_mul ε).sub_const 1
  have ha := (Real.continuous_arctan.tendsto (-1)).comp hz
  have h := (ha.const_mul 2).const_add Real.pi
  have hv : Real.pi + 2 * Real.arctan (-1) = Real.pi / 2 := by
    rw [Real.arctan_neg, Real.arctan_one]
    ring
  rw [hv] at h
  exact h

theorem short_parameter_atBot : Tendsto (parameter (-1)) atBot (𝓝 0) := by
  have hn : Tendsto (fun t : ℝ => -Real.exp (-rate * t)) atBot atBot := by
    simpa using Filter.Tendsto.const_mul_atTop_of_neg (by norm_num : (-1 : ℝ) < 0)
      exp_rate_atBot
  have hz : Tendsto (fun t : ℝ => -Real.exp (-rate * t) - 1) atBot atBot := by
    apply tendsto_atBot.mpr
    intro b
    filter_upwards [tendsto_atBot.mp hn (b + 1)] with t ht
    linarith
  have ha := (Real.tendsto_arctan_atBot.mono_right nhdsWithin_le_nhds).comp hz
  have h := (ha.const_mul 2).const_add Real.pi
  have hv : Real.pi + 2 * -(Real.pi / 2) = 0 := by ring
  rw [hv] at h
  change Tendsto (fun t => Real.pi + 2 * Real.arctan ((-1) * Real.exp (-rate * t) - 1))
    atBot (𝓝 0)
  simpa only [Function.comp_apply, neg_one_mul] using h

theorem long_parameter_atBot :
    Tendsto (parameter 1) atBot (𝓝 (2 * Real.pi)) := by
  have hz : Tendsto (fun t : ℝ => Real.exp (-rate * t) - 1) atBot atTop := by
    apply tendsto_atTop.mpr
    intro b
    filter_upwards [tendsto_atTop.mp exp_rate_atBot (b + 1)] with t ht
    linarith
  have ha := (Real.tendsto_arctan_atTop.mono_right nhdsWithin_le_nhds).comp hz
  have h := (ha.const_mul 2).const_add Real.pi
  have hv : Real.pi + 2 * (Real.pi / 2) = 2 * Real.pi := by ring
  rw [hv] at h
  change Tendsto (fun t => Real.pi + 2 * Real.arctan (1 * Real.exp (-rate * t) - 1))
    atBot (𝓝 (2 * Real.pi))
  simpa only [Function.comp_apply, one_mul] using h

private theorem range_of_limits {f : ℝ → ℝ} {a b : ℝ}
    (hf : Continuous f) (hmem : ∀ t, f t ∈ Ioo a b)
    (hlo : Tendsto f atBot (𝓝 a)) (hhi : Tendsto f atTop (𝓝 b)) :
    range f = Ioo a b := by
  ext s
  constructor
  · rintro ⟨t, rfl⟩
    exact hmem t
  · intro hs
    apply mem_range_of_exists_le_of_exists_ge hf
    · obtain ⟨t, ht⟩ := ((tendsto_order.mp hlo).2 s hs.1).exists
      exact ⟨t, ht.le⟩
    · obtain ⟨t, ht⟩ := ((tendsto_order.mp hhi).1 s hs.2).exists
      exact ⟨t, ht.le⟩

theorem short_parameter_range : range (parameter (-1)) = Ioo 0 (Real.pi / 2) :=
  range_of_limits (parameter_continuous (-1)) short_parameter_mem
    short_parameter_atBot (parameter_atTop (-1))

theorem long_parameter_range : range (parameter 1) = Ioo (Real.pi / 2) (2 * Real.pi) := by
  ext s
  constructor
  · rintro ⟨t, rfl⟩
    exact long_parameter_mem t
  · intro hs
    apply mem_range_of_exists_le_of_exists_ge (parameter_continuous 1)
    · obtain ⟨t, ht⟩ := ((tendsto_order.mp (parameter_atTop 1)).2 s hs.1).exists
      exact ⟨t, ht.le⟩
    · obtain ⟨t, ht⟩ := ((tendsto_order.mp long_parameter_atBot).1 s hs.2).exists
      exact ⟨t, ht.le⟩

theorem arc_continuous : Continuous arc := by
  apply continuous_pi
  intro i
  fin_cases i <;> dsimp [arc] <;> fun_prop

theorem short_complete_heteroclinic :
    (∀ t, trajectory (-1) t = coverFlow t (trajectory (-1) 0)) ∧
    range (trajectory (-1)) = arc '' Ioo 0 (Real.pi / 2) ∧
    Tendsto (trajectory (-1)) atBot (𝓝 (arc 0)) ∧
    Tendsto (trajectory (-1)) atTop (𝓝 (arc (Real.pi / 2))) := by
  refine ⟨trajectory_eq_coverFlow (-1), ?_, ?_, ?_⟩
  · change range (arc ∘ parameter (-1)) = _
    rw [range_comp, short_parameter_range]
  · exact (arc_continuous.tendsto 0).comp short_parameter_atBot
  · exact (arc_continuous.tendsto (Real.pi / 2)).comp (parameter_atTop (-1))

theorem long_complete_heteroclinic :
    (∀ t, trajectory 1 t = coverFlow t (trajectory 1 0)) ∧
    range (trajectory 1) = arc '' Ioo (Real.pi / 2) (2 * Real.pi) ∧
    Tendsto (trajectory 1) atBot (𝓝 (arc (2 * Real.pi))) ∧
    Tendsto (trajectory 1) atTop (𝓝 (arc (Real.pi / 2))) := by
  refine ⟨trajectory_eq_coverFlow 1, ?_, ?_, ?_⟩
  · change range (arc ∘ parameter 1) = _
    rw [range_comp, long_parameter_range]
  · exact (arc_continuous.tendsto (2 * Real.pi)).comp long_parameter_atBot
  · exact (arc_continuous.tendsto (Real.pi / 2)).comp (parameter_atTop 1)

theorem trajectory_injective {ε : ℝ} (hε : ε ≠ 0) :
    Function.Injective (trajectory ε) := by
  intro s t h
  apply parameter_injective hε
  have hc := congrFun h 0
  simpa [trajectory, arc] using hc

end ABCFlow.BankA

