/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreIQuarterEnclosure
import ABCFlow.KAMCoreIQuarterModel

/-! Refine the actual retained quarter hit from its already certified
endpoint residual. All derivative bounds reuse the accepted nominal trace;
no integration is repeated and no new root is chosen. -/
set_option autoImplicit false
noncomputable section
namespace ABCFlow.KAM.CoreITightQuarter
open Set KAMCoreIC0 ScaledFlowJointInterval CoreIQuarterTensor

def delta : ℚ := 1/17592186044416
def timeDelta : RationalInterval := ⟨-delta,delta⟩
def A (a : Fin 3) : Box := fun i => (CoreIQuarterEnclosure.nominalA a i).pad
  (variationalTimePad delta (CoreIQuarterEnclosure.nominalA a))
def paddedH (a b : Fin 3) : Box := fun i => (CoreIQuarterEnclosure.nominalH a b i).pad
  (TransportedSecondVariationalChecker.remainderRadius 0
    (CoreIQuarterEnclosure.nominalA a) (CoreIQuarterEnclosure.nominalA b)
    (CoreIQuarterEnclosure.nominalH a b) timeDelta)
def paddedK (a b c : Fin 3) : Box := fun i => (CoreIQuarterEnclosure.nominalK a b c i).pad
  (TransportedThirdVariationalChecker.remainderRadius 0
    (CoreIQuarterEnclosure.nominalA a) (CoreIQuarterEnclosure.nominalA b)
    (CoreIQuarterEnclosure.nominalA c) (CoreIQuarterEnclosure.nominalH a b)
    (CoreIQuarterEnclosure.nominalH a c) (CoreIQuarterEnclosure.nominalH b c)
    (CoreIQuarterEnclosure.nominalK a b c) timeDelta)
def H (a b : Fin 3) : Box := scale TrigInterval.piBounds (paddedH a b)
def K (a b c : Fin 3) : Box := scale (TrigInterval.piBounds.pow 2) (paddedK a b c)

variable {b t : ℝ} (hit : CoreIQuarterModel.Hit b t)
include hit

theorem signed_delta_mem : t-(Family.centerTime : ℝ) ∈
    (Family.finalBox 0).neg.dividePositive (Family.fieldBox 0) := by
  have he := congrArg (fun x : Space => x 0) (pi_smul_scaledFlow t (chart .i ![0,b]))
  change Real.pi * scaledFlow t (chart .i ![0,b]) 0 =
    coverFlow t (physicalCoreIStart b) 0 at he
  rw [hit.2.2.1, mul_zero] at he
  apply coverFlow_event_delta_mem (physicalCoreIStart b) 0 _ hit.2.1 he.symm
    (Family.final_mem b hit.1 0) (fun s hs => Family.field_mem b hit.1 s hs 0)
    (by decide +kernel)
  have hd : (0 : ℝ) ≤ Family.delta := by
    exact_mod_cast (show 0 ≤ Family.delta by decide +kernel)
  constructor <;> linarith

theorem delta_mem : t-(Family.centerTime : ℝ) ∈ timeDelta :=
  RationalInterval.mem_of_included (by decide +kernel) (signed_delta_mem hit)

theorem abs_delta_le : |t-(Family.centerTime : ℝ)| ≤ (delta : ℝ) := by
  have h := delta_mem hit
  change ((-delta : ℚ) : ℝ) ≤ _ ∧ _ ≤ (delta : ℝ) at h
  rw [Rat.cast_neg] at h
  exact abs_le.mpr h

theorem A_mem (a : Fin 3) : Mem (A a)
    (CoreIQuarterHigher.forward t (chart .i ![0,b]) (axis a)) :=
  flowDerivative_time_pad_mem (physicalCoreIStart b) (axis a)
    (by decide +kernel : 0 ≤ delta) (by decide +kernel : delta < 1/2)
    (abs_delta_le hit) (CoreIQuarterEnclosure.nominalA_mem b hit.1 a)

theorem paddedH_mem (a c : Fin 3) : Mem (paddedH a c)
    (flowHessian t (physicalCoreIStart b) (axis a) (axis c)) := by
  have h := HigherVariationalTimePad.hessian_time_pad_mem (Family.centerTime : ℝ)
    (physicalCoreIStart b) (axis a) (axis c)
    (by decide +kernel : TrigInterval.magnitude timeDelta < 1/2) (delta_mem hit)
    (CoreIQuarterEnclosure.nominalA_mem b hit.1 a)
    (CoreIQuarterEnclosure.nominalA_mem b hit.1 c)
    (CoreIQuarterEnclosure.nominalH_mem b hit.1 a c)
  have he : (Family.centerTime : ℝ)+(t-(Family.centerTime : ℝ))=t := by ring
  rw [he] at h
  exact h

theorem paddedK_mem (a c d : Fin 3) : Mem (paddedK a c d)
    (flowThirdDerivative t (physicalCoreIStart b) (axis a) (axis c) (axis d)) := by
  have h := HigherVariationalTimePad.third_time_pad_mem (Family.centerTime : ℝ)
    (physicalCoreIStart b) (axis a) (axis c) (axis d)
    (by decide +kernel : TrigInterval.magnitude timeDelta < 1/2) (delta_mem hit)
    (CoreIQuarterEnclosure.nominalA_mem b hit.1 a)
    (CoreIQuarterEnclosure.nominalA_mem b hit.1 c)
    (CoreIQuarterEnclosure.nominalA_mem b hit.1 d)
    (CoreIQuarterEnclosure.nominalH_mem b hit.1 a c)
    (CoreIQuarterEnclosure.nominalH_mem b hit.1 a d)
    (CoreIQuarterEnclosure.nominalH_mem b hit.1 c d)
    (CoreIQuarterEnclosure.nominalK_mem b hit.1 a c d)
  have he : (Family.centerTime : ℝ)+(t-(Family.centerTime : ℝ))=t := by ring
  rw [he] at h
  exact h

theorem H_mem (a c : Fin 3) : Mem (H a c)
    (CoreIQuarterHigher.hessian t (chart .i ![0,b]) (axis a) (axis c)) := by
  intro i
  rw [CoreIQuarterHigher.hessian, LocalJet.second_eq_iterated,
    CoreIQuarterEnclosure.iterated_coordinate 2 _ (scaledFlow_contDiff_spatial t 2),
    scaledFlow_second_coordinate_eq_flowHessian]
  exact RationalInterval.mul_mem TrigInterval.pi_mem (paddedH_mem hit a c i)

theorem K_mem (a c d : Fin 3) : Mem (K a c d)
    (CoreIQuarterHigher.cubic t (chart .i ![0,b]) (axis a) (axis c) (axis d)) := by
  intro i
  rw [CoreIQuarterHigher.cubic, LocalJet.third_eq_iterated,
    CoreIQuarterEnclosure.iterated_coordinate 3 _ (scaledFlow_contDiff_spatial t 3),
    scaledFlow_third_coordinate, ← flowThirdDerivative_coordinate]
  exact RationalInterval.mul_mem (RationalInterval.pow_mem TrigInterval.pi_mem 2)
    (paddedK_mem hit a c d i)

end ABCFlow.KAM.CoreITightQuarter
