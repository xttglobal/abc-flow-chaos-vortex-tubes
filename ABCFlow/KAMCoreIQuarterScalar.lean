/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreIC1.Column0.Consumer
import ABCFlow.KAMCoreIC1.Column1.Consumer
import ABCFlow.KAMCoreIC1.Column2.Consumer
import ABCFlow.KAMCoreIQuarterWitness

/-! The scalar is formed from fixed-time spatial derivative entries, evaluated
at the actual quarter hit. This file does not identify it with a return trace. -/
set_option autoImplicit false
noncomputable section
namespace ABCFlow.KAMCoreIC1
open Set KAM KAMCoreIC0

def quarterScalar (b t : ℝ) : ℝ :=
  flowDerivative t (physicalCoreIStart b) (Pi.single (2 : Fin 3) 1) 1 *
    (flowDerivative t (physicalCoreIStart b) (Pi.single (1 : Fin 3) 1) 0 *
      flowDerivative t (physicalCoreIStart b) (Pi.single (0 : Fin 3) 1) 2 -
     flowDerivative t (physicalCoreIStart b) (Pi.single (0 : Fin 3) 1) 0 *
      flowDerivative t (physicalCoreIStart b) (Pi.single (1 : Fin 3) 1) 2)

def scalarBox : RationalInterval := ⟨4529173264/10000000000, 4529173266/10000000000⟩

theorem scalar_mem (b : ℝ) (hb : b ∈ Family.bracket) (t : ℝ)
    (ht : t ∈ Icc ((Family.centerTime : ℝ)-Family.delta) ((Family.centerTime : ℝ)+Family.delta)) :
    quarterScalar b t ∈ scalarBox := by
  have h := RationalInterval.mul_mem (Column2.padded_mem b hb t ht 1)
    (RationalInterval.add_mem
      (RationalInterval.mul_mem (Column1.padded_mem b hb t ht 0) (Column0.padded_mem b hb t ht 2))
      (RationalInterval.neg_mem
        (RationalInterval.mul_mem (Column0.padded_mem b hb t ht 0) (Column1.padded_mem b hb t ht 2))))
  have hi : ((Column2.paddedBox 1).mul
      (((Column1.paddedBox 0).mul (Column0.paddedBox 2)).add
        (((Column0.paddedBox 0).mul (Column1.paddedBox 2)).neg))).Included scalarBox := by decide +kernel
  simpa only [quarterScalar, sub_eq_add_neg] using RationalInterval.mem_of_included hi h

theorem scalar_gate : 0 < scalarBox.lo ∧ scalarBox.hi < 1/2 := by decide +kernel

theorem exists_quarter_hit_with_scalar_bound :
    ∃ b ∈ Family.bracket, ∃ t ∈ Icc ((Family.centerTime : ℝ)-Family.delta)
      ((Family.centerTime : ℝ)+Family.delta),
      scaledFlow t (chart .i ![0,b]) 0 = 0 ∧
      scaledFlow t (chart .i ![0,b]) 2 = 1/2 ∧
      0 < 4*t ∧ 4*t ∈ periodBox ∧
      scaledFlow (4*t) (chart .i ![0,b]) = chart .i ![0,b] + scaledDeck (winding .i) ∧
      quarterScalar b t ∈ scalarBox := by
  obtain ⟨b, hb, t, ht, hx, hz, hp, hT, hc⟩ := core_i_quarter_hit_exists
  exact ⟨b, hb, t, ht, hx, hz, hp, hT, hc, scalar_mem b hb t ht⟩

end ABCFlow.KAMCoreIC1
