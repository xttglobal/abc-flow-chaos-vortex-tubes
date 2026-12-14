/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.QuadraticTangentTrace
import TimeProjectedVariation

/-! Time-projected first variations inside the unchanged quadratic spatial
predictor. Hessian tubes and the independent spatial tangent pad are retained. -/

set_option autoImplicit false
namespace ABCFlow.QuadraticStepCertificate

def timeVariationRow (c : QuadraticStepCertificate) (k : Fin 8)
    (a : RationalVector) : RationalInterval :=
  TimeProjectedVariation.tube (c.base.variation k) a

theorem timeVariationRow_mem {c : QuadraticStepCertificate} (h : c.check = true)
    {t : ℝ} (ht : t ∈ Set.Icc 0 (c.base.position.time : ℝ)) (k : Fin 8)
    (a : RationalVector) :
    rationalRow a (flowDerivative t (rationalVector c.input.center)
      (rationalVector (c.base.inputFrame k))) ∈ c.timeVariationRow k a :=
  TimeProjectedVariation.tube_mem (c.base.variation k)
    (AffineStepCertificate.variation_checked (base_checked h) k) _ _ (center_mem h)
    (fun _ => RationalInterval.mem_point _) ht a

def timeQuadraticRow (c : QuadraticStepCertificate) (k : Fin 3)
    (a : RationalVector) : RationalInterval :=
  (c.timeVariationRow (quadraticIndex k) a).add
    (rowBox a (fun i => (c.hessianTube k i).divNat (hessianDivisor k)))

theorem timeQuadraticRow_mem {c : QuadraticStepCertificate} (h : c.check = true)
    {t : ℝ} (ht : t ∈ Set.Icc 0 (c.base.position.time : ℝ)) (k : Fin 3)
    (a : RationalVector) :
    rationalRow a (QuadraticDoubleton.transportedQuadraticColumns t
      (rationalVector c.input.center) c.input.linearFrame c.input.quadraticFrame k) ∈
      c.timeQuadraticRow k a := by
  simp only [QuadraticDoubleton.transportedQuadraticColumns, map_add]
  apply RationalInterval.add_mem
  · simpa only [baseFrame_quadratic h] using c.timeVariationRow_mem h ht (quadraticIndex k) a
  · exact rowBox_mem a (hessianColumn_tube_mem h ht k)

end ABCFlow.QuadraticStepCertificate

namespace ABCFlow.QuadraticTangentStepCertificate
open QuadraticStepCertificate

def timeRowPredictorTube (c : QuadraticTangentStepCertificate) (j : Fin 2)
    (a : RationalVector) : RationalInterval :=
  ((c.position.timeVariationRow (linearIndex j) a).add
    (RationalInterval.sum Finset.univ fun k =>
      (QuadraticDoubleton.monomialDirectionBox c.position.input.parameters j k).mul
        (c.position.timeQuadraticRow k a))).add
    (RationalInterval.sum Finset.univ fun k => (c.inputBox j k).mul
      (c.position.timeVariationRow (remainderIndex k) a))

def timeProjectedTube (c : QuadraticTangentStepCertificate) (j : Fin 2)
    (a : RationalVector) : RationalInterval :=
  (c.timeRowPredictorTube j a).pad (rowMagnitude a * c.position.input.tangentPad c.inputBox
    ⟨0, c.position.base.position.time⟩ j)

theorem time_row_predictor_tube_mem (c : QuadraticTangentStepCertificate) (h : c.check = true)
    {ξ : Fin 2 → ℝ} {ζ : Fin 3 → ℝ} {j : Fin 2}
    (hξ : ∀ k, ξ k ∈ c.position.input.parameters k) (hζ : ∀ k, ζ k ∈ c.inputBox j k)
    {t : ℝ} (ht : t ∈ Set.Icc 0 (c.position.base.position.time : ℝ)) (a : RationalVector) :
    rationalRow a (c.position.input.transportedDirection t ξ j ζ) ∈ c.timeRowPredictorTube j a := by
  have hp := position_checked h
  simp only [QuadraticDoubleton.transportedDirection, affineCombination, map_sum, map_smul,
    map_add, smul_eq_mul]
  apply RationalInterval.add_mem
  · apply RationalInterval.add_mem
    · simpa only [baseFrame_linear hp] using
        c.position.timeVariationRow_mem hp ht (linearIndex j) a
    · apply RationalInterval.sum_mem
      intro k _
      exact RationalInterval.mul_mem (QuadraticDoubleton.monomialDirection_mem hξ j k)
        (c.position.timeQuadraticRow_mem hp ht k a)
  · apply RationalInterval.sum_mem
    intro k _
    apply RationalInterval.mul_mem (hζ k)
    simpa only [baseFrame_remainder hp] using
      c.position.timeVariationRow_mem hp ht (remainderIndex k) a

theorem time_projected_tube_sound (c : QuadraticTangentStepCertificate) (h : c.check = true)
    {ξ : Fin 2 → ℝ} {y u : Space} {j : Fin 2}
    (hy : c.position.input.MemAt ξ y) (hu : c.position.input.TangentMem c.inputBox ξ j u)
    {t : ℝ} (ht : t ∈ Set.Icc 0 (c.position.base.position.time : ℝ)) (a : RationalVector) :
    rationalRow a (flowDerivative t y u) ∈ c.timeProjectedTube j a := by
  obtain ⟨hξ, η, hη, rfl⟩ := hy
  obtain ⟨ζ, hζ, rfl⟩ := hu
  apply RationalInterval.pad_mem (c.time_row_predictor_tube_mem h hξ hζ ht a)
  rw [← map_sub]
  apply (rationalRow_supNorm_le a _).trans
  rw [Rat.cast_mul]
  apply mul_le_mul_of_nonneg_left _ (Rat.cast_nonneg.mpr (rowMagnitude_nonneg a))
  exact c.position.input.transportedDirection_error_le
    (show TrigInterval.magnitude ⟨0, c.position.base.position.time⟩ < 1 / 2 from
      lt_trans (AffineStepCertificate.tube_time_small (base_checked (position_checked h))) (by norm_num))
    (show t ∈ (⟨0, c.position.base.position.time⟩ : RationalInterval) from ⟨by simpa using ht.1, ht.2⟩)
    hξ hη hζ

end ABCFlow.QuadraticTangentStepCertificate

namespace ABCFlow.QuadraticTangentTrace

theorem time_projected_tube_sound (initial : QuadraticTangentState)
    (as bs : List QuadraticTangentStepCertificate) (c : QuadraticTangentStepCertificate)
    (h : check initial (as ++ c :: bs) = true)
    {ξ : Fin 2 → ℝ} {x u : Space} {j : Fin 2} (hx : initial.Represents ξ x j u) {t : ℝ}
    (ht : t ∈ Set.Icc (elapsed as : ℝ) ((elapsed as : ℝ) + c.position.base.position.time))
    (a : RationalVector) : rationalRow a (flowDerivative t x u) ∈ c.timeProjectedTube j a := by
  rw [check_append, Bool.and_eq_true] at h
  have hp := sound initial as h.1 hx
  have hc := h.2
  simp only [check_cons, Bool.and_eq_true] at hc
  have he : finish initial as = c.input := of_decide_eq_true hc.1
  rw [he] at hp
  have hh := c.time_projected_tube_sound hc.2.1 hp.1 hp.2 (t := t - (elapsed as : ℝ))
    (by constructor <;> linarith [ht.1, ht.2]) a
  have hd : flowDerivative (t - (elapsed as : ℝ)) (coverFlow (elapsed as : ℝ) x)
      (flowDerivative (elapsed as : ℝ) x u) = flowDerivative t x u := by
    rw [← ContinuousLinearMap.comp_apply, ← flowDerivative_add, sub_add_cancel]
  simpa only [hd] using hh

end ABCFlow.QuadraticTangentTrace
