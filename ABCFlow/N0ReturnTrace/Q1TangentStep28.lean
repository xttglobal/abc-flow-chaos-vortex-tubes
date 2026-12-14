/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState29
import ABCFlow.N0ReturnData.Q1TangentState28
import ABCFlow.N0ReturnTrace.Q1Step28

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step28 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step28
  inputBox := box28
  outputBox := box29
  tubeBox := ![![⟨(1721316267323 : ℚ) / 288230376151711744, (3930135295277 : ℚ) / 576460752303423488⟩, ⟨(-257547784519 : ℚ) / 144115188075855872, (-1602387968901 : ℚ) / 1152921504606846976⟩, ⟨(5813697229233 : ℚ) / 1152921504606846976, (403584906005 : ℚ) / 72057594037927936⟩], ![⟨(-3806831891057 : ℚ) / 1152921504606846976, (4360953551101 : ℚ) / 1152921504606846976⟩, ⟨(-731758854883947 : ℚ) / 1152921504606846976, (-88871113035639 : ℚ) / 144115188075855872⟩, ⟨(-673639157983847 : ℚ) / 1152921504606846976, (-657098586788091 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step28_accepted : step28.check = true := by
  apply step28.check_of_parts ABCFlow.N0ReturnTrace.Q1.step28_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1
