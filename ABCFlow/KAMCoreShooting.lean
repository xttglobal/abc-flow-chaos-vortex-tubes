/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.CoordinateShooting
import ABCFlow.KAMQuarterReturn
import Mathlib.Topology.Order.ProjIcc

/-! A compact shooting consumer for the actual core-i trajectory.
The numerical family and endpoint bounds are separate certificate obligations. -/
set_option autoImplicit false
noncomputable section
namespace ABCFlow.KAM
open Set

def physicalCoreIStart (b : ℝ) : Space := Real.pi • chart .i ![0, b]

theorem physicalCoreIStart_continuous : Continuous physicalCoreIStart := by
  unfold physicalCoreIStart
  simp only [chart_i, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_fin_one]
  fun_prop

theorem core_i_exists_of_quarter_family
    (bL bU tL tU : ℝ) (hb : bL ≤ bU) (hpositive : 0 < tL)
    (hfamily : ∀ b ∈ Icc bL bU, ∃! t : ℝ,
      t ∈ Icc tL tU ∧ coverFlow t (physicalCoreIStart b) 0 = 0)
    (hlower : ∀ t ∈ Icc tL tU,
      coverFlow t (physicalCoreIStart bL) 0 = 0 →
      coverFlow t (physicalCoreIStart bL) 2 ≤ Real.pi / 2)
    (hupper : ∀ t ∈ Icc tL tU,
      coverFlow t (physicalCoreIStart bU) 0 = 0 →
      Real.pi / 2 ≤ coverFlow t (physicalCoreIStart bU) 2) :
    ∃ b ∈ Icc bL bU, ∃ t ∈ Icc tL tU,
      coverFlow t (physicalCoreIStart b) 0 = 0 ∧
      coverFlow t (physicalCoreIStart b) 2 = Real.pi / 2 ∧
      0 < 4*t ∧
      scaledFlow (4*t) (chart .i ![0,b]) =
        chart .i ![0,b] + scaledDeck (winding .i) := by
  let τ : Icc bL bU → Icc tL tU := fun b =>
    ⟨(hfamily b b.property).choose, (hfamily b b.property).choose_spec.1.1⟩
  have hhit (b : Icc bL bU) : coverFlow (τ b) (physicalCoreIStart b) 0 = 0 :=
    (hfamily b b.property).choose_spec.1.2
  have hτ : Continuous τ := by
    apply continuous_of_unique_compact_root
      (fun p : Icc bL bU × Icc tL tU => coverFlow p.2 (physicalCoreIStart p.1) 0)
      ((continuous_apply 0).comp (coverFlow.cont'.comp
        ((continuous_subtype_val.comp continuous_snd).prodMk
          (physicalCoreIStart_continuous.comp (continuous_subtype_val.comp continuous_fst)))))
      0 τ hhit
    intro b t ht
    exact Subtype.ext ((hfamily b b.property).choose_spec.2 t ⟨t.property, ht⟩)
  let H : Icc bL bU → ℝ := fun b =>
    coverFlow (τ b) (physicalCoreIStart b) 2 - Real.pi / 2
  have hH : Continuous H :=
    ((continuous_apply 2).comp (coverFlow.cont'.comp
      ((continuous_subtype_val.comp hτ).prodMk
        (physicalCoreIStart_continuous.comp continuous_subtype_val)))).sub continuous_const
  have hleft : H (projIcc bL bU hb bL) ≤ 0 := by
    simp only [projIcc_left, H]
    exact sub_nonpos.mpr (hlower _ (τ ⟨bL, le_rfl, hb⟩).property (hhit _))
  have hright : 0 ≤ H (projIcc bL bU hb bU) := by
    simp only [projIcc_right, H]
    exact sub_nonneg.mpr (hupper _ (τ ⟨bU, hb, le_rfl⟩).property (hhit _))
  obtain ⟨b, _, he⟩ := intermediate_value_Icc hb
    (hH.comp continuous_projIcc).continuousOn (show (0 : ℝ) ∈
      Icc (H (projIcc bL bU hb bL)) (H (projIcc bL bU hb bU)) from ⟨hleft, hright⟩)
  let v := projIcc bL bU hb b
  have hz : coverFlow (τ v) (physicalCoreIStart v) 2 = Real.pi / 2 :=
    sub_eq_zero.mp he
  have hs0 := congrArg (fun x : Space => x 0) (pi_smul_scaledFlow (τ v) (chart .i ![0,(v : ℝ)]))
  have hs2 := congrArg (fun x : Space => x 2) (pi_smul_scaledFlow (τ v) (chart .i ![0,(v : ℝ)]))
  change Real.pi * scaledFlow (τ v) (chart .i ![0,(v : ℝ)]) 0 =
    coverFlow (τ v) (physicalCoreIStart v) 0 at hs0
  change Real.pi * scaledFlow (τ v) (chart .i ![0,(v : ℝ)]) 2 =
    coverFlow (τ v) (physicalCoreIStart v) 2 at hs2
  rw [hhit v] at hs0
  rw [hz] at hs2
  have hzero : scaledFlow (τ v) (chart .i ![0,(v : ℝ)]) 0 = 0 :=
    (mul_eq_zero.mp hs0).resolve_left Real.pi_ne_zero
  have hhalf : scaledFlow (τ v) (chart .i ![0,(v : ℝ)]) 2 = 1/2 := by
    apply mul_left_cancel₀ Real.pi_ne_zero
    nlinarith [hs2]
  exact ⟨v, v.property, τ v, (τ v).property, hhit v, hz,
    by nlinarith [(τ v).property.1], core_i_closes_of_quarter_hit v (τ v) hzero hhalf⟩

end ABCFlow.KAM
