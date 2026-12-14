/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Differential
import Mathlib.Analysis.Calculus.Deriv.Prod
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds

/-! Exact identities for the representative Bank A heteroclinic line.
No invariant-manifold existence or transversality is asserted here.
The two beta endpoints differ on the cover, although they project to one point.
-/

set_option autoImplicit false

namespace ABCFlow.BankA

noncomputable def arc (s : ℝ) : Space :=
  ![3 * Real.pi / 4 + s, 3 * Real.pi / 4, 3 * Real.pi / 4 - s]

def direction : Space := ![1, 0, -1]

noncomputable def speed (s : ℝ) : ℝ :=
  Real.sin (s + Real.pi / 4) - Real.sqrt 2 / 2

theorem sin_three_quarters : Real.sin (3 * Real.pi / 4) = Real.sqrt 2 / 2 := by
  rw [show 3 * Real.pi / 4 = Real.pi - Real.pi / 4 by ring,
    Real.sin_pi_sub, Real.sin_pi_div_four]

theorem cos_three_quarters : Real.cos (3 * Real.pi / 4) = -(Real.sqrt 2 / 2) := by
  rw [show 3 * Real.pi / 4 = Real.pi - Real.pi / 4 by ring,
    Real.cos_pi_sub, Real.cos_pi_div_four]

/-- Bank A: exact invariant-line vector-field identity. -/
theorem field_arc (s : ℝ) : field (arc s) = speed s • direction := by
  ext i
  fin_cases i <;>
    simp [field, arc, speed, direction, Real.sin_add, Real.sin_sub,
      Real.cos_add, Real.cos_sub, sin_three_quarters, cos_three_quarters,
      Real.sin_pi_div_four, Real.cos_pi_div_four] <;> ring

/-- The long representative starts at a translated lift of the beta point. -/
theorem long_start_deck : arc (2 * Real.pi) = arc 0 + deck ![1, 0, -1] := by
  ext i
  fin_cases i <;> simp [arc, deck] <;> ring

/-- The two beta endpoints are different points in the universal cover. -/
theorem long_start_ne_short_start : arc (2 * Real.pi) ≠ arc 0 := by
  intro h
  have h0 := congrFun h 0
  simp [arc] at h0

/-- Both endpoints of the short representative are actual equilibria. -/
theorem field_short_start : field (arc 0) = 0 := by
  rw [field_arc]
  simp [speed, Real.sin_pi_div_four]

theorem field_short_end : field (arc (Real.pi / 2)) = 0 := by
  rw [field_arc]
  have he : Real.pi / 2 + Real.pi / 4 = 3 * Real.pi / 4 := by ring
  simp [speed, he, sin_three_quarters]

/-- The whole invariant line has the expected tangent variational equation. -/
theorem jacobian_arc_direction (s : ℝ) :
    jacobian (arc s) direction =
      (Real.sqrt 2 / 2 * (Real.cos s - Real.sin s)) • direction := by
  ext i
  fin_cases i <;>
    simp [jacobian_apply, arc, direction, Real.sin_add, Real.sin_sub,
      Real.cos_add, Real.cos_sub, sin_three_quarters, cos_three_quarters] <;> ring

def betaNormal : Space := ![1, 1, 1]
def alphaNormal : Space := ![1, -1, 1]

/-- Complete linearization formula at beta, including its transverse plane. -/
theorem jacobian_beta (v : Space) :
    jacobian (arc 0) v = (Real.sqrt 2 / 2) •
      (v - (v 0 + v 1 + v 2) • betaNormal) := by
  ext i
  fin_cases i <;>
    simp [Matrix.vecHead, Matrix.vecTail, jacobian_apply, arc, betaNormal, sin_three_quarters, cos_three_quarters] <;> ring

/-- Complete linearization formula at alpha, including its transverse plane. -/
theorem jacobian_alpha (v : Space) :
    jacobian (arc (Real.pi / 2)) v = (Real.sqrt 2 / 2) •
      ((v 0 - v 1 + v 2) • alphaNormal - v) := by
  ext i
  fin_cases i <;>
    simp [Matrix.vecHead, Matrix.vecTail, jacobian_apply, arc, alphaNormal, Real.sin_add, Real.sin_sub,
      Real.cos_add, Real.cos_sub, sin_three_quarters, cos_three_quarters] <;> ring

theorem beta_plane_eigen (v : Space) (hv : v 0 + v 1 + v 2 = 0) :
    jacobian (arc 0) v = (Real.sqrt 2 / 2) • v := by
  rw [jacobian_beta]
  simp [hv]

theorem alpha_plane_eigen (v : Space) (hv : v 0 - v 1 + v 2 = 0) :
    jacobian (arc (Real.pi / 2)) v = -(Real.sqrt 2 / 2) • v := by
  rw [jacobian_alpha]
  simp [hv]

theorem beta_normal_eigen :
    jacobian (arc 0) betaNormal = -(Real.sqrt 2) • betaNormal := by
  rw [jacobian_beta]
  ext i
  fin_cases i <;> simp [betaNormal] <;> ring

theorem alpha_normal_eigen :
    jacobian (arc (Real.pi / 2)) alphaNormal = Real.sqrt 2 • alphaNormal := by
  rw [jacobian_alpha]
  ext i
  fin_cases i <;> simp [alphaNormal] <;> ring


/-! Algebraic replacement for the sampled cone-boundary sign checks. -/
noncomputable def projectiveField (s ψ : ℝ) : ℝ :=
  Real.sqrt 2 * Real.cos ψ ^ 2 -
    Real.cos (s + Real.pi / 4) * Real.cos ψ * Real.sin ψ -
    Real.sin (s + Real.pi / 4) * Real.sin ψ ^ 2

noncomputable def boundaryLow (P Q : ℝ) : ℝ :=
  Real.sqrt 2 * ((2 + Real.sqrt 3) / 4) - Q / 4 - P * ((2 - Real.sqrt 3) / 4)
noncomputable def boundaryHigh (P Q : ℝ) : ℝ :=
  Real.sqrt 2 * ((2 - Real.sqrt 3) / 4) - Q / 4 - P * ((2 + Real.sqrt 3) / 4)

theorem cone_constants :
    (7 / 5 : ℝ) ≤ Real.sqrt 2 ∧ Real.sqrt 2 ≤ 3 / 2 ∧
    0 ≤ (2 - Real.sqrt 3) / 4 ∧ (2 - Real.sqrt 3) / 4 ≤ 3 / 40 ∧
    (37 / 40 : ℝ) ≤ (2 + Real.sqrt 3) / 4 := by
  have h2 := Real.sq_sqrt (by norm_num : (0 : ℝ) ≤ 2)
  have h3 := Real.sq_sqrt (by norm_num : (0 : ℝ) ≤ 3)
  have h2p := Real.sqrt_nonneg (2 : ℝ)
  have h3p := Real.sqrt_nonneg (3 : ℝ)
  refine ⟨?_, ?_, ?_, ?_, ?_⟩ <;> nlinarith

theorem boundaryLow_pos {P Q : ℝ} (hP : P ≤ 1) (hQ : Q ≤ 1) :
    (9 / 10 : ℝ) < boundaryLow P Q := by
  obtain ⟨h2l, _, hc0, hcu, hdl⟩ := cone_constants
  have hm := mul_le_mul h2l hdl (by norm_num : (0 : ℝ) ≤ 37 / 40)
    (Real.sqrt_nonneg 2)
  have hn := (mul_le_mul_of_nonneg_right hP hc0).trans (by simpa using hcu)
  dsimp [boundaryLow]
  nlinarith

theorem boundaryHigh_short_neg {P Q : ℝ}
    (hP : (7 / 10 : ℝ) ≤ P) (hQ : -(3 / 4 : ℝ) ≤ Q) :
    boundaryHigh P Q < -(1 / 3 : ℝ) := by
  obtain ⟨_, h2u, hc0, hcu, hdl⟩ := cone_constants
  have hm := mul_le_mul h2u hcu hc0 (by norm_num : (0 : ℝ) ≤ 3 / 2)
  have hn := mul_le_mul hP hdl (by norm_num : (0 : ℝ) ≤ 37 / 40)
    (by linarith : 0 ≤ P)
  dsimp [boundaryHigh]
  nlinarith

theorem boundaryHigh_end_neg {P Q : ℝ}
    (hP : (21 / 80 : ℝ) ≤ P) (hQ : 0 ≤ Q) :
    boundaryHigh P Q < -(1 / 8 : ℝ) := by
  obtain ⟨_, h2u, hc0, hcu, hdl⟩ := cone_constants
  have hm := mul_le_mul h2u hcu hc0 (by norm_num : (0 : ℝ) ≤ 3 / 2)
  have hn := mul_le_mul hP hdl (by norm_num : (0 : ℝ) ≤ 37 / 40)
    (by linarith : 0 ≤ P)
  dsimp [boundaryHigh]
  nlinarith

theorem projectiveField_double_angle (s ψ : ℝ) :
    projectiveField s ψ =
      Real.sqrt 2 * (1 / 2 + Real.cos (2 * ψ) / 2) -
      Real.cos (s + Real.pi / 4) * Real.sin (2 * ψ) / 2 -
      Real.sin (s + Real.pi / 4) * (1 / 2 - Real.cos (2 * ψ) / 2) := by
  rw [projectiveField, Real.cos_sq, Real.sin_sq_eq_half_sub, Real.sin_two_mul]
  ring

theorem boundary_beta_low (s : ℝ) :
    projectiveField s (Real.pi / 4 - Real.pi / 6) =
      boundaryLow (Real.sin (s + Real.pi / 4)) (Real.cos (s + Real.pi / 4)) := by
  rw [projectiveField_double_angle,
    show 2 * (Real.pi / 4 - Real.pi / 6) = Real.pi / 6 by ring,
    Real.cos_pi_div_six, Real.sin_pi_div_six]
  dsimp [boundaryLow]
  ring

theorem boundary_beta_high (s : ℝ) :
    projectiveField s (Real.pi / 4 + Real.pi / 6) =
      boundaryHigh (Real.sin (s + Real.pi / 4)) (Real.cos (s + Real.pi / 4)) := by
  rw [projectiveField_double_angle,
    show 2 * (Real.pi / 4 + Real.pi / 6) = Real.pi - Real.pi / 6 by ring,
    Real.cos_pi_sub, Real.sin_pi_sub, Real.cos_pi_div_six, Real.sin_pi_div_six]
  dsimp [boundaryHigh]
  ring

theorem boundary_alpha_high (s : ℝ) :
    projectiveField s (-Real.pi / 4 + Real.pi / 6) =
      boundaryLow (Real.sin (s + Real.pi / 4)) (-Real.cos (s + Real.pi / 4)) := by
  rw [projectiveField_double_angle,
    show 2 * (-Real.pi / 4 + Real.pi / 6) = -(Real.pi / 6) by ring,
    Real.cos_neg, Real.sin_neg, Real.cos_pi_div_six, Real.sin_pi_div_six]
  dsimp [boundaryLow]
  ring

theorem boundary_alpha_low (s : ℝ) :
    projectiveField s (-Real.pi / 4 - Real.pi / 6) =
      boundaryHigh (Real.sin (s + Real.pi / 4)) (-Real.cos (s + Real.pi / 4)) := by
  rw [projectiveField_double_angle,
    show 2 * (-Real.pi / 4 - Real.pi / 6) = -(Real.pi - Real.pi / 6) by ring,
    Real.cos_neg, Real.sin_neg, Real.cos_pi_sub, Real.sin_pi_sub,
    Real.cos_pi_div_six, Real.sin_pi_div_six]
  dsimp [boundaryHigh]
  ring

theorem short_coefficients {s : ℝ} (hs : s ∈ Set.Icc 0 (Real.pi / 2)) :
    (7 / 10 : ℝ) ≤ Real.sin (s + Real.pi / 4) ∧
    -(3 / 4 : ℝ) ≤ Real.cos (s + Real.pi / 4) ∧
    Real.cos (s + Real.pi / 4) ≤ 3 / 4 := by
  have hp := Real.pi_pos
  have hlo : Real.sqrt 2 / 2 ≤ Real.sin (s + Real.pi / 4) := by
    by_cases h : s ≤ Real.pi / 4
    · simpa only [Real.sin_pi_div_four] using
        Real.sin_le_sin_of_le_of_le_pi_div_two
          (by linarith : -(Real.pi / 2) ≤ Real.pi / 4)
          (by linarith : s + Real.pi / 4 ≤ Real.pi / 2)
          (by linarith [hs.1] : Real.pi / 4 ≤ s + Real.pi / 4)
    · have he := Real.sin_le_sin_of_le_of_le_pi_div_two
          (by linarith : -(Real.pi / 2) ≤ Real.pi / 4)
          (by linarith : Real.pi - (s + Real.pi / 4) ≤ Real.pi / 2)
          (by linarith [hs.2] : Real.pi / 4 ≤ Real.pi - (s + Real.pi / 4))
      simpa only [Real.sin_pi_sub, Real.sin_pi_div_four] using he
  have hqu := Real.cos_le_cos_of_nonneg_of_le_pi
    (by linarith : 0 ≤ Real.pi / 4)
    (by linarith [hs.2] : s + Real.pi / 4 ≤ Real.pi)
    (by linarith [hs.1] : Real.pi / 4 ≤ s + Real.pi / 4)
  have hql := Real.cos_le_cos_of_nonneg_of_le_pi
    (by linarith [hs.1] : 0 ≤ s + Real.pi / 4)
    (by linarith : 3 * Real.pi / 4 ≤ Real.pi)
    (by linarith [hs.2] : s + Real.pi / 4 ≤ 3 * Real.pi / 4)
  rw [Real.cos_pi_div_four] at hqu
  rw [cos_three_quarters] at hql
  obtain ⟨h2l, h2u, _⟩ := cone_constants
  exact ⟨by linarith, by linarith, by linarith⟩

/-- Four cone-boundary signs on the entire short arc, without a sampled scan.
The alpha inequalities are written for the backward vector field. -/
theorem short_cone_signs {s : ℝ} (hs : s ∈ Set.Icc 0 (Real.pi / 2)) :
    (9 / 10 : ℝ) < projectiveField s (Real.pi / 4 - Real.pi / 6) ∧
    projectiveField s (Real.pi / 4 + Real.pi / 6) < -(1 / 3 : ℝ) ∧
    (1 / 3 : ℝ) < -projectiveField s (-Real.pi / 4 - Real.pi / 6) ∧
    -projectiveField s (-Real.pi / 4 + Real.pi / 6) < -(9 / 10 : ℝ) := by
  obtain ⟨hP, hQl, hQu⟩ := short_coefficients hs
  rw [boundary_beta_low, boundary_beta_high, boundary_alpha_low, boundary_alpha_high]
  have hP1 := Real.sin_le_one (s + Real.pi / 4)
  have hQ1 := Real.cos_le_one (s + Real.pi / 4)
  have hnQ1 : -Real.cos (s + Real.pi / 4) ≤ 1 := by
    linarith [Real.neg_one_le_cos (s + Real.pi / 4)]
  exact ⟨boundaryLow_pos hP1 hQ1, boundaryHigh_short_neg hP hQl,
    by linarith [boundaryHigh_short_neg hP (show -(3 / 4 : ℝ) ≤
      -Real.cos (s + Real.pi / 4) by linarith)],
    by linarith [boundaryLow_pos hP1 hnQ1]⟩


/-- The two inward-pointing boundaries which are uniform in the arc parameter. -/
theorem inner_cone_signs (s : ℝ) :
    (9 / 10 : ℝ) < projectiveField s (Real.pi / 4 - Real.pi / 6) ∧
    -projectiveField s (-Real.pi / 4 + Real.pi / 6) < -(9 / 10 : ℝ) := by
  rw [boundary_beta_low, boundary_alpha_high]
  have hP := Real.sin_le_one (s + Real.pi / 4)
  have hQ := Real.cos_le_one (s + Real.pi / 4)
  have hnQ : -Real.cos (s + Real.pi / 4) ≤ 1 := by
    linarith [Real.neg_one_le_cos (s + Real.pi / 4)]
  exact ⟨boundaryLow_pos hP hQ, by linarith [boundaryLow_pos hP hnQ]⟩

theorem end_trig_bounds {u : ℝ} (hu : u ∈ Set.Icc 0 (1 / 2 : ℝ)) :
    (21 / 80 : ℝ) ≤ Real.sin (Real.pi / 4 - u) ∧
    0 ≤ Real.cos (Real.pi / 4 - u) := by
  have hsin : Real.sin u ≤ 1 / 2 := by
    have h := (le_abs_self (Real.sin u)).trans (Real.abs_sin_le_abs (x := u))
    rw [abs_of_nonneg hu.1] at h
    linarith [hu.2]
  have hcos : (7 / 8 : ℝ) ≤ Real.cos u := by
    have h := Real.one_sub_sq_div_two_le_cos (x := u)
    have hu2 : u ^ 2 ≤ 1 / 4 := by nlinarith [hu.1, hu.2]
    linarith
  have hdiff : (3 / 8 : ℝ) ≤ Real.cos u - Real.sin u := by linarith
  have hr : (7 / 10 : ℝ) ≤ Real.sqrt 2 / 2 := by linarith [cone_constants.1]
  have hm := mul_le_mul hr hdiff (by norm_num : (0 : ℝ) ≤ 3 / 8)
    (by positivity : 0 ≤ Real.sqrt 2 / 2)
  constructor
  · rw [Real.sin_sub, Real.sin_pi_div_four, Real.cos_pi_div_four]
    nlinarith
  · apply Real.cos_nonneg_of_mem_Icc
    constructor <;> linarith [Real.two_le_pi, hu.1, hu.2]

theorem long_beta_coefficients {s : ℝ}
    (hs : s ∈ Set.Icc (2 * Real.pi - 1 / 2) (2 * Real.pi)) :
    (21 / 80 : ℝ) ≤ Real.sin (s + Real.pi / 4) ∧
    0 ≤ Real.cos (s + Real.pi / 4) := by
  rw [show s + Real.pi / 4 = (Real.pi / 4 - (2 * Real.pi - s)) +
    2 * Real.pi by ring, Real.sin_add_two_pi, Real.cos_add_two_pi]
  apply end_trig_bounds
  constructor <;> linarith [hs.1, hs.2]

theorem long_alpha_coefficients {s : ℝ}
    (hs : s ∈ Set.Icc (Real.pi / 2) (Real.pi / 2 + 1 / 2)) :
    (21 / 80 : ℝ) ≤ Real.sin (s + Real.pi / 4) ∧
    Real.cos (s + Real.pi / 4) ≤ 0 := by
  rw [show s + Real.pi / 4 = Real.pi - (Real.pi / 4 - (s - Real.pi / 2)) by ring,
    Real.sin_pi_sub, Real.cos_pi_sub]
  have h := end_trig_bounds (u := s - Real.pi / 2)
    (by constructor <;> linarith [hs.1, hs.2])
  exact ⟨h.1, neg_nonpos.mpr h.2⟩

theorem long_beta_cone_signs {s : ℝ}
    (hs : s ∈ Set.Icc (2 * Real.pi - 1 / 2) (2 * Real.pi)) :
    (9 / 10 : ℝ) < projectiveField s (Real.pi / 4 - Real.pi / 6) ∧
    projectiveField s (Real.pi / 4 + Real.pi / 6) < -(1 / 8 : ℝ) := by
  refine ⟨(inner_cone_signs s).1, ?_⟩
  rw [boundary_beta_high]
  exact boundaryHigh_end_neg (long_beta_coefficients hs).1 (long_beta_coefficients hs).2

theorem long_alpha_cone_signs {s : ℝ}
    (hs : s ∈ Set.Icc (Real.pi / 2) (Real.pi / 2 + 1 / 2)) :
    (1 / 8 : ℝ) < -projectiveField s (-Real.pi / 4 - Real.pi / 6) ∧
    -projectiveField s (-Real.pi / 4 + Real.pi / 6) < -(9 / 10 : ℝ) := by
  refine ⟨?_, (inner_cone_signs s).2⟩
  rw [boundary_alpha_low]
  have h := boundaryHigh_end_neg (long_alpha_coefficients hs).1
    (neg_nonneg.mpr (long_alpha_coefficients hs).2)
  linarith


/-- Scalar fencing with strict inward boundary fields. No uniform error or
unknown neighborhood radius is assumed: only the ODE and boundary signs. -/
theorem scalar_interval_invariant {F : ℝ → ℝ → ℝ} {ψ : ℝ → ℝ}
    {a b lo hi : ℝ}
    (hd : ∀ t ∈ Set.Icc a b, HasDerivAt ψ (F t (ψ t)) t)
    (hlo : ∀ t ∈ Set.Ico a b, 0 < F t lo)
    (hhi : ∀ t ∈ Set.Ico a b, F t hi < 0)
    (hinit : ψ a ∈ Set.Icc lo hi) :
    Set.MapsTo ψ (Set.Icc a b) (Set.Icc lo hi) := by
  have hc : ContinuousOn ψ (Set.Icc a b) :=
    fun t ht => (hd t ht).continuousAt.continuousWithinAt
  have hu : ∀ ⦃t⦄, t ∈ Set.Icc a b → ψ t ≤ hi := by
    apply image_le_of_deriv_right_lt_deriv_boundary
      (f' := fun t => F t (ψ t)) (B := fun _ => hi) (B' := fun _ => 0)
      hc (fun t ht => (hd t ⟨ht.1, ht.2.le⟩).hasDerivWithinAt)
      hinit.2 (fun t => hasDerivAt_const t hi)
    intro t ht he
    change F t (ψ t) < 0
    rw [he]
    exact hhi t ht
  have hl : ∀ ⦃t⦄, t ∈ Set.Icc a b → -ψ t ≤ -lo := by
    apply image_le_of_deriv_right_lt_deriv_boundary
      (f' := fun t => -F t (ψ t)) (B := fun _ => -lo) (B' := fun _ => 0)
      hc.neg (fun t ht => (hd t ⟨ht.1, ht.2.le⟩).neg.hasDerivWithinAt)
      (neg_le_neg hinit.1) (fun t => hasDerivAt_const t (-lo))
    intro t ht he
    change -ψ t = -lo at he
    have he' : ψ t = lo := by linarith
    change -F t (ψ t) < 0
    rw [he']
    exact neg_neg_of_pos (hlo t ht)
  intro t ht
  exact ⟨by linarith [hl ht], hu ht⟩

theorem short_beta_cone_invariant {s ψ : ℝ → ℝ} {a b : ℝ}
    (hs : ∀ t ∈ Set.Icc a b, s t ∈ Set.Icc 0 (Real.pi / 2))
    (hd : ∀ t ∈ Set.Icc a b, HasDerivAt ψ (projectiveField (s t) (ψ t)) t)
    (hinit : ψ a ∈ Set.Icc (Real.pi / 4 - Real.pi / 6) (Real.pi / 4 + Real.pi / 6)) :
    Set.MapsTo ψ (Set.Icc a b)
      (Set.Icc (Real.pi / 4 - Real.pi / 6) (Real.pi / 4 + Real.pi / 6)) := by
  apply scalar_interval_invariant hd _ _ hinit
  · intro t ht
    linarith [(short_cone_signs (hs t ⟨ht.1, ht.2.le⟩)).1]
  · intro t ht
    linarith [(short_cone_signs (hs t ⟨ht.1, ht.2.le⟩)).2.1]

theorem long_beta_cone_invariant {s ψ : ℝ → ℝ} {a b : ℝ}
    (hs : ∀ t ∈ Set.Icc a b, s t ∈ Set.Icc (2 * Real.pi - 1 / 2) (2 * Real.pi))
    (hd : ∀ t ∈ Set.Icc a b, HasDerivAt ψ (projectiveField (s t) (ψ t)) t)
    (hinit : ψ a ∈ Set.Icc (Real.pi / 4 - Real.pi / 6) (Real.pi / 4 + Real.pi / 6)) :
    Set.MapsTo ψ (Set.Icc a b)
      (Set.Icc (Real.pi / 4 - Real.pi / 6) (Real.pi / 4 + Real.pi / 6)) := by
  apply scalar_interval_invariant hd _ _ hinit
  · intro t ht
    linarith [(long_beta_cone_signs (hs t ⟨ht.1, ht.2.le⟩)).1]
  · intro t ht
    linarith [(long_beta_cone_signs (hs t ⟨ht.1, ht.2.le⟩)).2]

/-- Alpha-side time is reversed, as recorded explicitly by the minus sign in
its ODE. This is not forward invariance under the original vector field. -/
theorem short_alpha_cone_invariant {s ψ : ℝ → ℝ} {a b : ℝ}
    (hs : ∀ t ∈ Set.Icc a b, s t ∈ Set.Icc 0 (Real.pi / 2))
    (hd : ∀ t ∈ Set.Icc a b, HasDerivAt ψ (-projectiveField (s t) (ψ t)) t)
    (hinit : ψ a ∈ Set.Icc (-Real.pi / 4 - Real.pi / 6) (-Real.pi / 4 + Real.pi / 6)) :
    Set.MapsTo ψ (Set.Icc a b)
      (Set.Icc (-Real.pi / 4 - Real.pi / 6) (-Real.pi / 4 + Real.pi / 6)) := by
  apply scalar_interval_invariant (F := fun t z => -projectiveField (s t) z) hd _ _ hinit
  · intro t ht
    linarith [(short_cone_signs (hs t ⟨ht.1, ht.2.le⟩)).2.2.1]
  · intro t ht
    linarith [(short_cone_signs (hs t ⟨ht.1, ht.2.le⟩)).2.2.2]

theorem long_alpha_cone_invariant {s ψ : ℝ → ℝ} {a b : ℝ}
    (hs : ∀ t ∈ Set.Icc a b, s t ∈ Set.Icc (Real.pi / 2) (Real.pi / 2 + 1 / 2))
    (hd : ∀ t ∈ Set.Icc a b, HasDerivAt ψ (-projectiveField (s t) (ψ t)) t)
    (hinit : ψ a ∈ Set.Icc (-Real.pi / 4 - Real.pi / 6) (-Real.pi / 4 + Real.pi / 6)) :
    Set.MapsTo ψ (Set.Icc a b)
      (Set.Icc (-Real.pi / 4 - Real.pi / 6) (-Real.pi / 4 + Real.pi / 6)) := by
  apply scalar_interval_invariant (F := fun t z => -projectiveField (s t) z) hd _ _ hinit
  · intro t ht
    linarith [(long_alpha_cone_signs (hs t ⟨ht.1, ht.2.le⟩)).1]
  · intro t ht
    linarith [(long_alpha_cone_signs (hs t ⟨ht.1, ht.2.le⟩)).2]

/-- Eliminate an unknown asymptotic neighborhood by propagating a sufficiently
early point. The limit is an explicit input. -/
theorem scalar_interval_of_limit_atBot {F : ℝ → ℝ → ℝ} {ψ : ℝ → ℝ}
    {b center lo hi : ℝ}
    (hd : ∀ t ≤ b, HasDerivAt ψ (F t (ψ t)) t)
    (hlo : ∀ t ≤ b, 0 < F t lo)
    (hhi : ∀ t ≤ b, F t hi < 0)
    (hc : center ∈ Set.Ioo lo hi)
    (hlim : Filter.Tendsto ψ Filter.atBot (nhds center)) :
    ψ b ∈ Set.Icc lo hi := by
  have he : ∀ᶠ t in Filter.atBot, ψ t ∈ Set.Icc lo hi := by
    filter_upwards [(tendsto_order.mp hlim).1 lo hc.1,
      (tendsto_order.mp hlim).2 hi hc.2] with t htlo hthi
    exact ⟨htlo.le, hthi.le⟩
  obtain ⟨a, ha, hab⟩ := (he.and (Filter.eventually_le_atBot b)).exists
  exact scalar_interval_invariant (fun t ht => hd t ht.2)
    (fun t ht => hlo t ht.2.le) (fun t ht => hhi t ht.2.le) ha ⟨hab, le_rfl⟩


/-- The covector pairing is explicit: `Space` carries the sup norm, so this
must not silently use a Hilbert adjoint for a different normed-space instance. -/
noncomputable def normalPair (n v : Space) : ℝ := ∑ i, n i * v i

/-- Negative transpose of the actual field Jacobian, in coordinates. -/
noncomputable def normalField (x n : Space) : Space :=
  ![-Real.cos (x 0) * n 1 + Real.sin (x 0) * n 2,
    Real.sin (x 1) * n 0 - Real.cos (x 1) * n 2,
    -Real.cos (x 2) * n 0 + Real.sin (x 2) * n 1]

theorem normalField_pairing (x n v : Space) :
    normalPair (normalField x n) v + normalPair n (jacobian x v) = 0 := by
  simp [normalPair, normalField, jacobian_apply, Fin.sum_univ_succ]
  ring

/-- Pairing an adjoint solution with a variational solution has zero derivative.
The identification of manifold tangent vectors with those solutions remains
an invariant-manifold consumer, not an assumption hidden in `normalField`. -/
theorem normalPair_hasDerivAt_zero {x n v : ℝ → Space} {t : ℝ}
    (hn : HasDerivAt n (normalField (x t) (n t)) t)
    (hv : HasDerivAt v (jacobian (x t) (v t)) t) :
    HasDerivAt (fun u => normalPair (n u) (v u)) 0 t := by
  have h : HasDerivAt (fun u => ∑ i, n u i * v u i)
      (∑ i, ((normalField (x t) (n t)) i * v t i +
        n t i * (jacobian (x t) (v t)) i)) t := by
    exact HasDerivAt.fun_sum fun i _ =>
      ((hasDerivAt_pi.mp hn) i).mul ((hasDerivAt_pi.mp hv) i)
  have hz : (∑ i, ((normalField (x t) (n t)) i * v t i +
      n t i * (jacobian (x t) (v t)) i)) = 0 := by
    rw [Finset.sum_add_distrib]
    exact normalField_pairing (x t) (n t) (v t)
  simpa only [normalPair, hz] using h

/-- The exact two-coordinate adjoint system along the invariant line. -/
theorem normalField_arc (s a b : ℝ) :
    normalField (arc s) ![a, b, a] =
      ![Real.cos (s + Real.pi / 4) * a + Real.sin (s + Real.pi / 4) * b,
        Real.sqrt 2 * a,
        Real.cos (s + Real.pi / 4) * a + Real.sin (s + Real.pi / 4) * b] := by
  ext i
  fin_cases i <;>
    simp [normalField, arc, Real.sin_add, Real.sin_sub, Real.cos_add, Real.cos_sub,
      sin_three_quarters, cos_three_quarters, Real.sin_pi_div_four, Real.cos_pi_div_four] <;>
    ring

/-- Angular numerator of the reduced adjoint system at a unit representative.
This is the actual trigonometric field whose cone signs were proved above. -/
theorem normalField_angular_numerator (s ψ : ℝ) :
    Real.cos ψ * (normalField (arc s) ![Real.cos ψ, Real.sin ψ, Real.cos ψ]) 1 -
      Real.sin ψ * (normalField (arc s) ![Real.cos ψ, Real.sin ψ, Real.cos ψ]) 0 =
      projectiveField s ψ := by
  rw [normalField_arc]
  simp [projectiveField]
  ring


/-- Cancelling radial scale in a differentiable polar representative gives
exactly the projective field. Nonvanishing scale is explicit. -/
theorem polar_adjoint_equations {s ψ ρ ρ' ψ' : ℝ} (hρ : ρ ≠ 0)
    (ha : ρ' * Real.cos ψ - ρ * Real.sin ψ * ψ' =
      Real.cos (s + Real.pi / 4) * (ρ * Real.cos ψ) +
      Real.sin (s + Real.pi / 4) * (ρ * Real.sin ψ))
    (hb : ρ' * Real.sin ψ + ρ * Real.cos ψ * ψ' =
      Real.sqrt 2 * (ρ * Real.cos ψ)) :
    ψ' = projectiveField s ψ := by
  apply mul_left_cancel₀ hρ
  have hunit := congrArg (fun u : ℝ => ρ * ψ' * u) (Real.cos_sq_add_sin_sq ψ)
  calc
    ρ * ψ' = Real.cos ψ * (ρ' * Real.sin ψ + ρ * Real.cos ψ * ψ') -
        Real.sin ψ * (ρ' * Real.cos ψ - ρ * Real.sin ψ * ψ') := by
      nlinarith only [hunit]
    _ = Real.cos ψ * (Real.sqrt 2 * (ρ * Real.cos ψ)) -
        Real.sin ψ * (Real.cos (s + Real.pi / 4) * (ρ * Real.cos ψ) +
          Real.sin (s + Real.pi / 4) * (ρ * Real.sin ψ)) := by rw [ha, hb]
    _ = ρ * projectiveField s ψ := by unfold projectiveField; ring


/-- The plane annihilated by a normal covector, with its pairing explicit. -/
noncomputable def normalPlane (n : Space) : Submodule ℝ Space where
  carrier := {v | normalPair n v = 0}
  zero_mem' := by simp [normalPair]
  add_mem' := by
    intro v w hv hw
    change normalPair n (v + w) = 0
    simp only [normalPair, Pi.add_apply, mul_add, Finset.sum_add_distrib]
    change normalPair n v + normalPair n w = 0
    rw [hv, hw, add_zero]
  smul_mem' := by
    intro a v hv
    change normalPair n (a • v) = 0
    change (∑ i, n i * (a * v i)) = 0
    calc
      (∑ i, n i * (a * v i)) = a * normalPair n v := by
        unfold normalPair
        rw [Finset.mul_sum]
        apply Finset.sum_congr rfl
        intro i _
        ring
      _ = 0 := by rw [hv, mul_zero]

/-- Explicit linear-algebra witness for transversality of the reduced normal
planes. This does not assume that the planes are manifold tangent planes. -/
theorem reduced_normalPlanes_sup {a b c d : ℝ} (hdet : a * d - b * c ≠ 0) :
    normalPlane ![a, b, a] ⊔ normalPlane ![c, d, c] = ⊤ := by
  apply top_unique
  intro v _
  let y : Space :=
    ![-b * (c * (v 0 + v 2) + d * v 1) / (a * d - b * c),
      a * (c * (v 0 + v 2) + d * v 1) / (a * d - b * c), 0]
  have hdet' : -(c * b) + d * a ≠ 0 := by
    convert hdet using 1 <;> ring
  have hy : y ∈ normalPlane ![a, b, a] := by
    change normalPair ![a, b, a] y = 0
    simp [normalPair, y, Fin.sum_univ_succ] <;> field_simp [hdet, hdet'] <;> ring
  have hz : v - y ∈ normalPlane ![c, d, c] := by
    change c * (v 0 - (-b * (c * (v 0 + v 2) + d * v 1) / (a * d - b * c))) +
      (d * (v 1 - a * (c * (v 0 + v 2) + d * v 1) / (a * d - b * c)) +
      (c * (v 2 - 0) + 0)) = 0
    have hc := mul_inv_cancel₀ hdet
    simp only [div_eq_mul_inv]
    linear_combination -(c * (v 0 + v 2) + d * v 1) * hc
  exact Submodule.mem_sup.mpr ⟨y, hy, v - y, hz, by abel⟩

/-- The two fixed 30-degree cones are disjoint even as projective directions.
Hence their normal planes are transverse without transporting them to a
measurement point. This theorem does not identify actual
short-arc tangent planes with these covectors. -/
theorem short_cone_normalPlanes_sup {p r : ℝ}
    (hp : p ∈ Set.Icc (Real.pi / 4 - Real.pi / 6) (Real.pi / 4 + Real.pi / 6))
    (hr : r ∈ Set.Icc (-Real.pi / 4 - Real.pi / 6) (-Real.pi / 4 + Real.pi / 6)) :
    normalPlane ![Real.cos p, Real.sin p, Real.cos p] ⊔
      normalPlane ![Real.cos r, Real.sin r, Real.cos r] = ⊤ := by
  apply reduced_normalPlanes_sup
  have hpos := Real.sin_pos_of_pos_of_lt_pi
    (by linarith [hp.1, hr.2, Real.pi_pos] : 0 < p - r)
    (by linarith [hp.2, hr.1, Real.pi_pos] : p - r < Real.pi)
  rw [Real.sin_sub] at hpos
  intro hz
  nlinarith

end ABCFlow.BankA








