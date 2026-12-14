/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.MeasureTheory.Integral.Bochner.Set
import Mathlib.MeasureTheory.Integral.Lebesgue.Basic

/-! The radial Jacobian integral, including coincident endpoints. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.RadialGeometry
open Set MeasureTheory
open scoped ENNReal

theorem lintegral_ofReal_id_Icc {a b : ℝ} (ha : 0 ≤ a) (hab : a ≤ b) :
    (∫⁻ r in Set.Icc a b, ENNReal.ofReal r) =
      ENNReal.ofReal ((b ^ 2 - a ^ 2) / 2) := by
  have hi : Integrable (fun r : ℝ => r) (volume.restrict (Set.Icc a b)) :=
    continuous_id.integrableOn_Icc
  have hn : 0 ≤ᵐ[volume.restrict (Set.Icc a b)] (fun r : ℝ => r) := by
    apply (ae_restrict_iff' measurableSet_Icc).mpr
    exact Filter.Eventually.of_forall (fun r hr => ha.trans hr.1)
  calc
    (∫⁻ r in Set.Icc a b, ENNReal.ofReal r) =
        ENNReal.ofReal (∫ r in Set.Icc a b, r) :=
      (ofReal_integral_eq_lintegral_ofReal hi hn).symm
    _ = ENNReal.ofReal ((b ^ 2 - a ^ 2) / 2) := by
      rw [integral_Icc_eq_integral_Ioc,
        ← intervalIntegral.integral_of_le hab, integral_id]

theorem lintegral_weighted_indicator_Ioi {a b : ℝ} (ha : 0 < a) (hab : a ≤ b) :
    (∫⁻ r in Set.Ioi (0 : ℝ), ENNReal.ofReal r *
      (Set.Icc a b).indicator (fun _ : ℝ => (1 : ℝ≥0∞)) r) =
      ENNReal.ofReal ((b ^ 2 - a ^ 2) / 2) := by
  have he :
      (fun r : ℝ => ENNReal.ofReal r *
        (Set.Icc a b).indicator (fun _ : ℝ => (1 : ℝ≥0∞)) r) =
      (Set.Icc a b).indicator (fun r : ℝ => ENNReal.ofReal r) := by
    funext r
    by_cases hr : r ∈ Set.Icc a b <;> simp [hr]
  have hs : Set.Icc a b ∩ Set.Ioi (0 : ℝ) = Set.Icc a b := by
    apply Set.inter_eq_left.mpr
    intro r hr
    exact ha.trans_le hr.1
  rw [he, setLIntegral_indicator measurableSet_Icc, hs]
  exact lintegral_ofReal_id_Icc ha.le hab

end ABCFlow.RadialGeometry

