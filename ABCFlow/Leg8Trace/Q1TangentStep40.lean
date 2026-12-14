/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState41
import ABCFlow.Leg8Data.Q1TangentState40
import ABCFlow.Leg8Trace.Q1Step40

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step40 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step40
  inputBox := box40
  outputBox := box41
  tubeBox := ![![⟨(5018711164881 : ℚ) / 144115188075855872, (46797098696413 : ℚ) / 1152921504606846976⟩, ⟨(-13683959361591 : ℚ) / 576460752303423488, (-11297969168615 : ℚ) / 576460752303423488⟩, ⟨(27456348981443 : ℚ) / 1152921504606846976, (15982814383963 : ℚ) / 576460752303423488⟩], ![⟨(178942480921415 : ℚ) / 1152921504606846976, (213681070658717 : ℚ) / 1152921504606846976⟩, ⟨(-102662259017805 : ℚ) / 144115188075855872, (-814545661983455 : ℚ) / 1152921504606846976⟩, ⟨(-271826657619877 : ℚ) / 576460752303423488, (-62272950263455 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step40_accepted : step40.check = true := by
  apply step40.check_of_parts ABCFlow.Leg8Trace.Q1.step40_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1
