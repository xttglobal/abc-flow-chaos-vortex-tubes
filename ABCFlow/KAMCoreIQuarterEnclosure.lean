/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreIQuarterStep25
import ABCFlow.KAMCoreIQuarterBounds
import ABCFlow.HigherVariationalTimePad

/-! Complete nominal quarter tensors, signed true-time padding, physical
to scaled derivative conversion, and the determinant-one inverse. This
module uses all 26 actual higher steps, imported through `KAMCoreIQuarterStep25`. -/
set_option autoImplicit false
noncomputable section
namespace ABCFlow.KAM.CoreIQuarterEnclosure
open Set ScaledFlowJointInterval CoreIQuarterTensor KAMCoreIC0 KAMCoreIC1

def nominalA : Fin 3 → Box := ![Column0.finalBox,Column1.finalBox,Column2.finalBox]
def A : Fin 3 → Box := ![Column0.paddedBox,Column1.paddedBox,Column2.paddedBox]
def zeroBox : Box := fun _ => RationalInterval.point 0
def canonicalH : Fin 3 → Fin 3 → Box :=
  ![![KAMCoreIQuarterStep25.h00.output,KAMCoreIQuarterStep25.h01.output,KAMCoreIQuarterStep25.h02.output],
    ![zeroBox,KAMCoreIQuarterStep25.h11.output,KAMCoreIQuarterStep25.h12.output],
    ![zeroBox,zeroBox,KAMCoreIQuarterStep25.h22.output]]
def canonicalK : Fin 3 → Fin 3 → Fin 3 → Box :=
  ![![![KAMCoreIQuarterStep25.k000.output,KAMCoreIQuarterStep25.k001.output,KAMCoreIQuarterStep25.k002.output],
      ![zeroBox,KAMCoreIQuarterStep25.k011.output,KAMCoreIQuarterStep25.k012.output],
      ![zeroBox,zeroBox,KAMCoreIQuarterStep25.k022.output]],
    ![![zeroBox,zeroBox,zeroBox],![zeroBox,KAMCoreIQuarterStep25.k111.output,KAMCoreIQuarterStep25.k112.output],
      ![zeroBox,zeroBox,KAMCoreIQuarterStep25.k122.output]],
    ![![zeroBox,zeroBox,zeroBox],![zeroBox,zeroBox,zeroBox],![zeroBox,zeroBox,KAMCoreIQuarterStep25.k222.output]]]
def nominalH := symmetricH canonicalH
def nominalK := symmetricK canonicalK
def timeDelta : RationalInterval := ⟨-Family.delta,Family.delta⟩
def paddedH (a b : Fin 3) : Box := fun i => (nominalH a b i).pad
  (TransportedSecondVariationalChecker.remainderRadius 0 (nominalA a) (nominalA b) (nominalH a b) timeDelta)
def paddedK (a b c : Fin 3) : Box := fun i => (nominalK a b c i).pad
  (TransportedThirdVariationalChecker.remainderRadius 0 (nominalA a) (nominalA b) (nominalA c)
    (nominalH a b) (nominalH a c) (nominalH b c) (nominalK a b c) timeDelta)
def H (a b : Fin 3) : Box := scale TrigInterval.piBounds (paddedH a b)
def K (a b c : Fin 3) : Box := scale (TrigInterval.piBounds.pow 2) (paddedK a b c)

theorem nominalA_mem (b : ℝ) (hb : b ∈ Family.bracket) (a : Fin 3) :
    Mem (nominalA a) (flowDerivative (Family.centerTime : ℝ) (physicalCoreIStart b) (axis a)) := by
  fin_cases a
  · exact Column0.final_mem b hb
  · exact Column1.final_mem b hb
  · exact Column2.final_mem b hb

theorem nominalH_mem (b : ℝ) (hb : b ∈ Family.bracket) :
    ∀ a c, Mem (nominalH a c) (flowHessian (Family.centerTime : ℝ) (physicalCoreIStart b) (axis a) (axis c)) := by
  apply symmetricH_mem
  intro a c hac
  fin_cases a <;> fin_cases c <;>
    simp_all [Fin.le_def]
  all_goals first
  | exact KAMCoreIQuarterStep25.h00_actual b hb
  | exact KAMCoreIQuarterStep25.h01_actual b hb
  | exact KAMCoreIQuarterStep25.h02_actual b hb
  | exact KAMCoreIQuarterStep25.h11_actual b hb
  | exact KAMCoreIQuarterStep25.h12_actual b hb
  | exact KAMCoreIQuarterStep25.h22_actual b hb

theorem nominalK_mem (b : ℝ) (hb : b ∈ Family.bracket) :
    ∀ a c d, Mem (nominalK a c d)
      (flowThirdDerivative (Family.centerTime : ℝ) (physicalCoreIStart b) (axis a) (axis c) (axis d)) := by
  apply symmetricK_mem
  intro a c d hac hcd
  fin_cases a <;> fin_cases c <;> fin_cases d <;>
    simp_all [Fin.le_def]
  all_goals first
  | exact KAMCoreIQuarterStep25.k000_actual b hb
  | exact KAMCoreIQuarterStep25.k001_actual b hb
  | exact KAMCoreIQuarterStep25.k002_actual b hb
  | exact KAMCoreIQuarterStep25.k011_actual b hb
  | exact KAMCoreIQuarterStep25.k012_actual b hb
  | exact KAMCoreIQuarterStep25.k022_actual b hb
  | exact KAMCoreIQuarterStep25.k111_actual b hb
  | exact KAMCoreIQuarterStep25.k112_actual b hb
  | exact KAMCoreIQuarterStep25.k122_actual b hb
  | exact KAMCoreIQuarterStep25.k222_actual b hb

variable {b t : ℝ} (hb : b ∈ Family.bracket)
variable (ht : t ∈ Icc ((Family.centerTime : ℝ)-Family.delta) ((Family.centerTime : ℝ)+Family.delta))
include hb ht

omit hb in
theorem delta_mem : t-(Family.centerTime : ℝ) ∈ timeDelta := by
  constructor
  · change ((-Family.delta : ℚ) : ℝ) ≤ _
    push_cast
    linarith [ht.1]
  · change _ ≤ (Family.delta : ℝ)
    linarith [ht.2]

theorem A_mem (a : Fin 3) : Mem (A a)
    (CoreIQuarterHigher.forward t (chart .i ![0,b]) (axis a)) := by
  fin_cases a
  · exact Column0.padded_mem b hb t ht
  · exact Column1.padded_mem b hb t ht
  · exact Column2.padded_mem b hb t ht

theorem paddedH_mem (a c : Fin 3) : Mem (paddedH a c)
    (flowHessian t (physicalCoreIStart b) (axis a) (axis c)) := by
  have h := HigherVariationalTimePad.hessian_time_pad_mem (Family.centerTime : ℝ)
    (physicalCoreIStart b) (axis a) (axis c)
    (by decide +kernel : TrigInterval.magnitude timeDelta < 1/2) (delta_mem ht)
    (nominalA_mem b hb a) (nominalA_mem b hb c) (nominalH_mem b hb a c)
  have he : (Family.centerTime : ℝ) + (t - (Family.centerTime : ℝ)) = t := by ring
  rw [he] at h
  exact h

theorem paddedK_mem (a c d : Fin 3) : Mem (paddedK a c d)
    (flowThirdDerivative t (physicalCoreIStart b) (axis a) (axis c) (axis d)) := by
  have h := HigherVariationalTimePad.third_time_pad_mem (Family.centerTime : ℝ)
    (physicalCoreIStart b) (axis a) (axis c) (axis d)
    (by decide +kernel : TrigInterval.magnitude timeDelta < 1/2) (delta_mem ht)
    (nominalA_mem b hb a) (nominalA_mem b hb c) (nominalA_mem b hb d)
    (nominalH_mem b hb a c) (nominalH_mem b hb a d) (nominalH_mem b hb c d)
    (nominalK_mem b hb a c d)
  have he : (Family.centerTime : ℝ) + (t - (Family.centerTime : ℝ)) = t := by ring
  rw [he] at h
  exact h

omit hb ht in
theorem iterated_coordinate (n : ℕ) (f : Space → Space)
    (hf : ContDiff ℝ n f) (x : Space) (d : Fin n → Space) (i : Fin 3) :
    (iteratedFDeriv ℝ n f x d) i = iteratedFDeriv ℝ n (fun y => f y i) x d := by
  have he := (ContinuousLinearMap.proj i : Space →L[ℝ] ℝ).iteratedFDeriv_comp_left
    hf.contDiffAt (x := x) (i := n) le_rfl
  simpa only [Function.comp_apply, ContinuousLinearMap.proj_apply] using!
    (congrArg (fun M => M d) he).symm

theorem H_mem (a c : Fin 3) : Mem (H a c)
    (CoreIQuarterHigher.hessian t (chart .i ![0,b]) (axis a) (axis c)) := by
  intro i
  rw [CoreIQuarterHigher.hessian, LocalJet.second_eq_iterated,
    iterated_coordinate 2 _ (scaledFlow_contDiff_spatial t 2),
    scaledFlow_second_coordinate_eq_flowHessian]
  exact RationalInterval.mul_mem TrigInterval.pi_mem (paddedH_mem hb ht a c i)

theorem K_mem (a c d : Fin 3) : Mem (K a c d)
    (CoreIQuarterHigher.cubic t (chart .i ![0,b]) (axis a) (axis c) (axis d)) := by
  intro i
  rw [CoreIQuarterHigher.cubic, LocalJet.third_eq_iterated,
    iterated_coordinate 3 _ (scaledFlow_contDiff_spatial t 3),
    scaledFlow_third_coordinate, ← flowThirdDerivative_coordinate]
  exact RationalInterval.mul_mem (RationalInterval.pow_mem TrigInterval.pi_mem 2) (paddedK_mem hb ht a c d i)

def minor (a b c d : RationalInterval) : RationalInterval := (a.mul b).add (c.mul d).neg
def B : Fin 3 → Box :=
  ![![minor (A 1 1) (A 2 2) (A 2 1) (A 1 2),
      minor (A 2 1) (A 0 2) (A 0 1) (A 2 2),
      minor (A 0 1) (A 1 2) (A 1 1) (A 0 2)],
    ![minor (A 2 0) (A 1 2) (A 1 0) (A 2 2),
      minor (A 0 0) (A 2 2) (A 2 0) (A 0 2),
      minor (A 1 0) (A 0 2) (A 0 0) (A 1 2)],
    ![minor (A 1 0) (A 2 1) (A 2 0) (A 1 1),
      minor (A 2 0) (A 0 1) (A 0 0) (A 2 1),
      minor (A 0 0) (A 1 1) (A 1 0) (A 0 1)]]

theorem B_mem (a : Fin 3) : Mem (B a)
    (CoreIQuarterHigher.backward t (chart .i ![0,b]) (axis a)) := by
  intro i
  change scaledSpatialMatrix (-t) (scaledFlow t (chart .i ![0,b])) i a ∈ B a i
  rw [backward_matrix, Matrix.adjugate_fin_three]
  have h (j k : Fin 3) : scaledSpatialMatrix t (chart .i ![0,b]) k j ∈ A j k := A_mem hb ht j k
  have hm (a b c d e f g h' : Fin 3) := RationalInterval.add_mem
    (RationalInterval.mul_mem (h a b) (h c d))
    (RationalInterval.neg_mem (RationalInterval.mul_mem (h e f) (h g h')))
  fin_cases a <;> fin_cases i
  · simpa [B,minor,sub_eq_add_neg, mul_comm] using hm 1 1 2 2 2 1 1 2
  · simpa [B,minor,sub_eq_add_neg, add_comm, mul_comm] using hm 2 1 0 2 0 1 2 2
  · simpa [B,minor,sub_eq_add_neg, mul_comm] using hm 0 1 1 2 1 1 0 2
  · simpa [B,minor,sub_eq_add_neg, add_comm, mul_comm] using hm 2 0 1 2 1 0 2 2
  · simpa [B,minor,sub_eq_add_neg, mul_comm] using hm 0 0 2 2 2 0 0 2
  · simpa [B,minor,sub_eq_add_neg, add_comm, mul_comm] using hm 1 0 0 2 0 0 1 2
  · simpa [B,minor,sub_eq_add_neg, mul_comm] using hm 1 0 2 1 2 0 1 1
  · simpa [B,minor,sub_eq_add_neg, add_comm, mul_comm] using hm 2 0 0 1 0 0 2 1
  · simpa [B,minor,sub_eq_add_neg, mul_comm] using hm 0 0 1 1 1 0 0 1

def context : CoreIQuarterBounds.Context := ⟨A,B,H,K⟩
theorem context_valid : context.Valid t (chart .i ![0,b]) :=
  ⟨A_mem hb ht, B_mem hb ht, H_mem hb ht, K_mem hb ht⟩

end ABCFlow.KAM.CoreIQuarterEnclosure

