/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreIC1.Column2.Block0
import ABCFlow.KAMCoreIC1.Column2.Block1
import ABCFlow.KAMCoreIC1.Column2.Block2
import ABCFlow.KAMCoreIC1.Column2.Block3
import ABCFlow.KAMCoreIC1.Column2.Block4
import ABCFlow.KAMCoreIC1.Column2.Block5
import ABCFlow.KAMCoreIC1.Column2.Block6
import ABCFlow.VariationalTrace
import ABCFlow.VariationalTimePad
import ABCFlow.KAMCoreIC0.Family.Consumer
set_option autoImplicit false
set_option maxRecDepth 65536
namespace ABCFlow.KAMCoreIC1.Column2
open Set KAM
def initialDirection : JetChecker.Box := ![⟨(0 : ℚ) / 1, (0 : ℚ) / 1⟩, ⟨(0 : ℚ) / 1, (0 : ℚ) / 1⟩, ⟨(1 : ℚ) / 1, (1 : ℚ) / 1⟩]
def finalBox : JetChecker.Box := ![⟨(102026387974857319 : ℚ) / 1152921504606846976, (102026387975005629 : ℚ) / 1152921504606846976⟩, ⟨(-775906173555373971 : ℚ) / 1152921504606846976, (-775906173555197253 : ℚ) / 1152921504606846976⟩, ⟨(878083486252565717 : ℚ) / 1152921504606846976, (878083486252646551 : ℚ) / 1152921504606846976⟩]
def paddedBox : JetChecker.Box := ![⟨(102026387957295649 : ℚ) / 1152921504606846976, (102026387992567299 : ℚ) / 1152921504606846976⟩, ⟨(-775906173572935641 : ℚ) / 1152921504606846976, (-775906173537635583 : ℚ) / 1152921504606846976⟩, ⟨(878083486235004047 : ℚ) / 1152921504606846976, (878083486270208221 : ℚ) / 1152921504606846976⟩]
def trace : List VariationalStepCertificate := [variation0, variation1, variation2, variation3, variation4, variation5, variation6, variation7, variation8, variation9, variation10, variation11, variation12, variation13, variation14, variation15, variation16, variation17, variation18, variation19, variation20, variation21, variation22, variation23, variation24, variation25]
theorem trace_accepted : VariationalTrace.check KAMCoreIC0.Family.initial initialDirection trace = true := by
  simp only [trace, VariationalTrace.check, variation0_accepted, variation1_accepted, variation2_accepted, variation3_accepted, variation4_accepted, variation5_accepted, variation6_accepted, variation7_accepted, variation8_accepted, variation9_accepted, variation10_accepted, variation11_accepted, variation12_accepted, variation13_accepted, variation14_accepted, variation15_accepted, variation16_accepted, variation17_accepted, variation18_accepted, variation19_accepted, variation20_accepted, variation21_accepted, variation22_accepted, variation23_accepted, variation24_accepted, variation25_accepted,
    Bool.true_and, Bool.and_true, Bool.and_eq_true]
  decide +kernel
theorem elapsed_exact : VariationalTrace.elapsed trace = KAMCoreIC0.Family.centerTime := by decide +kernel
theorem finish_exact : VariationalTrace.finishDirection initialDirection trace = finalBox := rfl
theorem direction_mem (i : Fin 3) : (Pi.single (2 : Fin 3) (1 : ℝ) : Space) i ∈ initialDirection i := by
  fin_cases i <;> constructor <;> norm_num [initialDirection, Pi.single_apply, Fin.ext_iff]
theorem final_mem (b : ℝ) (hb : b ∈ KAMCoreIC0.Family.bracket) :
    ∀ i, flowDerivative (KAMCoreIC0.Family.centerTime : ℝ) (physicalCoreIStart b)
      (Pi.single (2 : Fin 3) (1 : ℝ)) i ∈ finalBox i := by
  have h := (VariationalTrace.sound KAMCoreIC0.Family.initial initialDirection trace trace_accepted
    (physicalCoreIStart b) (Pi.single (2 : Fin 3) (1 : ℝ))
    (KAMCoreIC0.Family.initial_mem b hb) direction_mem).2
  rw [elapsed_exact, finish_exact] at h
  exact h
theorem padded_mem (b : ℝ) (hb : b ∈ KAMCoreIC0.Family.bracket) (t : ℝ)
    (ht : t ∈ Icc ((KAMCoreIC0.Family.centerTime : ℝ)-KAMCoreIC0.Family.delta)
      ((KAMCoreIC0.Family.centerTime : ℝ)+KAMCoreIC0.Family.delta)) :
    ∀ i, flowDerivative t (physicalCoreIStart b) (Pi.single (2 : Fin 3) (1 : ℝ)) i ∈ paddedBox i := by
  have hd : |t-(KAMCoreIC0.Family.centerTime : ℝ)| ≤ (KAMCoreIC0.Family.delta : ℝ) :=
    abs_le.mpr ⟨by linarith [ht.1], by linarith [ht.2]⟩
  have h := flowDerivative_time_pad_mem (physicalCoreIStart b) (Pi.single (2 : Fin 3) (1 : ℝ))
    (by decide +kernel : 0 ≤ KAMCoreIC0.Family.delta)
    (by decide +kernel : KAMCoreIC0.Family.delta < 1/2) hd (final_mem b hb)
  intro i
  exact RationalInterval.mem_of_included (by fin_cases i <;> decide +kernel) (h i)
end ABCFlow.KAMCoreIC1.Column2
