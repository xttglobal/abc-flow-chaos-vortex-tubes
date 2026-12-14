/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ScalarTangentTrace
import TimeProjectedTangentTube

/-! Final-step scalar residual refinement. All original spatial pads
and time-polynomial bounds remain. -/

set_option autoImplicit false
namespace ABCFlow.ScalarTangentTube
open QuadraticStepCertificate ScalarTangentStep

def remainderTube (c : QuadraticTangentStepCertificate) (j : Fin 2)
    (a s : RationalVector) (I : RationalInterval) : RationalInterval :=
  I.add (RationalInterval.sum Finset.univ fun k => (c.inputBox j k).mul
    ((c.position.timeVariationRow (remainderIndex k) a).add (RationalInterval.point (-s k))))

def predictorTube (c : QuadraticTangentStepCertificate) (j : Fin 2)
    (a s : RationalVector) (I : RationalInterval) : RationalInterval :=
  ((c.position.timeVariationRow (linearIndex j) a).add
    (RationalInterval.sum Finset.univ fun k =>
      (QuadraticDoubleton.monomialDirectionBox c.position.input.parameters j k).mul
        (c.position.timeQuadraticRow k a))).add (remainderTube c j a s I)

def tube (c : QuadraticTangentStepCertificate) (j : Fin 2)
    (a s : RationalVector) (I : RationalInterval) : RationalInterval :=
  (predictorTube c j a s I).pad (rowMagnitude a * c.position.input.tangentPad c.inputBox
    ⟨0, c.position.base.position.time⟩ j)

theorem predictor_mem (c : QuadraticTangentStepCertificate) (h : c.check = true)
    {ξ : Fin 2 → ℝ} {ζ : Fin 3 → ℝ} {j : Fin 2}
    (hξ : ∀ k, ξ k ∈ c.position.input.parameters k) (hζ : ∀ k, ζ k ∈ c.inputBox j k)
    {t : ℝ} (ht : t ∈ Set.Icc 0 (c.position.base.position.time : ℝ))
    (a s : RationalVector) {I : RationalInterval} (hs : rationalRow s ζ ∈ I) :
    rationalRow a (c.position.input.transportedDirection t ξ j ζ) ∈ predictorTube c j a s I := by
  have hp := QuadraticTangentStepCertificate.position_checked h
  simp only [QuadraticDoubleton.transportedDirection, affineCombination, map_sum, map_smul,
    map_add, smul_eq_mul]
  apply RationalInterval.add_mem
  · apply RationalInterval.add_mem
    · simpa only [baseFrame_linear hp] using c.position.timeVariationRow_mem hp ht (linearIndex j) a
    · apply RationalInterval.sum_mem
      intro k _
      exact RationalInterval.mul_mem (QuadraticDoubleton.monomialDirection_mem hξ j k)
        (c.position.timeQuadraticRow_mem hp ht k a)
  · have he (v : Fin 3 → ℝ) : (∑ k, ζ k * v k) =
        rationalRow s ζ + ∑ k, ζ k * (v k - (s k : ℝ)) := by
      rw [rationalRow_apply, ← Finset.sum_add_distrib]
      apply Finset.sum_congr rfl
      intro k _
      ring
    rw [he]
    apply RationalInterval.add_mem hs
    apply RationalInterval.sum_mem
    intro k _
    apply RationalInterval.mul_mem (hζ k)
    have hm := c.position.timeVariationRow_mem hp ht (remainderIndex k) a
    simp only [baseFrame_remainder hp] at hm
    simpa only [Rat.cast_neg, sub_eq_add_neg] using
      RationalInterval.add_mem hm (RationalInterval.mem_point (-s k))

theorem tube_sound (c : QuadraticTangentStepCertificate) (h : c.check = true)
    {ξ : Fin 2 → ℝ} {y u : Space} {j : Fin 2} {s : RationalVector} {I : RationalInterval}
    (hy : Carries c.input s I ξ y j u)
    {t : ℝ} (ht : t ∈ Set.Icc 0 (c.position.base.position.time : ℝ)) (a : RationalVector) :
    rationalRow a (flowDerivative t y u) ∈ tube c j a s I := by
  obtain ⟨hpos, ζ, hζ, hu, hs⟩ := hy
  obtain ⟨hξ, η, hη, rfl⟩ := hpos
  rw [hu]
  apply RationalInterval.pad_mem (predictor_mem c h hξ hζ ht a s hs)
  rw [← map_sub]
  apply (rationalRow_supNorm_le a _).trans
  rw [Rat.cast_mul]
  apply mul_le_mul_of_nonneg_left _ (Rat.cast_nonneg.mpr (rowMagnitude_nonneg a))
  exact c.position.input.transportedDirection_error_le
    (show TrigInterval.magnitude ⟨0, c.position.base.position.time⟩ < 1 / 2 from
      lt_trans (AffineStepCertificate.tube_time_small (base_checked
        (QuadraticTangentStepCertificate.position_checked h))) (by norm_num))
    (show t ∈ (⟨0, c.position.base.position.time⟩ : RationalInterval) from ⟨by simpa using ht.1, ht.2⟩)
    hξ hη hζ

theorem trace_sound (initial : QuadraticTangentState) (w : ScalarTangentTrace.Witness)
    (as bs : List QuadraticTangentStepCertificate) (c : QuadraticTangentStepCertificate)
    (h : QuadraticTangentTrace.check initial (as ++ c :: bs) = true)
    (hw : w.check initial as = true)
    {ξ : Fin 2 → ℝ} {x u : Space} {j : Fin 2} (hx : initial.Represents ξ x j u) {t : ℝ}
    (ht : t ∈ Set.Icc (QuadraticTangentTrace.elapsed as : ℝ)
      ((QuadraticTangentTrace.elapsed as : ℝ) + c.position.base.position.time)) (a : RationalVector) :
    rationalRow a (flowDerivative t x u) ∈ tube c j a w.finish.row (w.finish.bounds j) := by
  rw [QuadraticTangentTrace.check_append, Bool.and_eq_true] at h
  have hp := w.sound initial as h.1 hw hx
  have hc := h.2
  simp only [QuadraticTangentTrace.check_cons, Bool.and_eq_true] at hc
  have he : QuadraticTangentTrace.finish initial as = c.input := of_decide_eq_true hc.1
  rw [he] at hp
  have hh := tube_sound c hc.2.1 hp (t := t - (QuadraticTangentTrace.elapsed as : ℝ))
    (by constructor <;> linarith [ht.1, ht.2]) a
  have hd : flowDerivative (t - (QuadraticTangentTrace.elapsed as : ℝ))
      (coverFlow (QuadraticTangentTrace.elapsed as : ℝ) x)
      (flowDerivative (QuadraticTangentTrace.elapsed as : ℝ) x u) = flowDerivative t x u := by
    rw [← ContinuousLinearMap.comp_apply, ← flowDerivative_add, sub_add_cancel]
  simpa only [hd] using hh

end ABCFlow.ScalarTangentTube
