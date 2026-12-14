/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState103
import ABCFlow.Leg2Data.Q1TangentState102
import ABCFlow.Leg2Trace.Q1Step102

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step102 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step102
  inputBox := box102
  outputBox := box103
  tubeBox := ![![⟨(-165279548263775 : ℚ) / 1152921504606846976, (-136850991644331 : ℚ) / 1152921504606846976⟩, ⟨(-102676298984117 : ℚ) / 144115188075855872, (-363726112104029 : ℚ) / 576460752303423488⟩, ⟨(-883140175588039 : ℚ) / 1152921504606846976, (-787295978486629 : ℚ) / 1152921504606846976⟩], ![⟨(-267015638289483 : ℚ) / 576460752303423488, (-207314980377415 : ℚ) / 576460752303423488⟩, ⟨(-3183904079877827 : ℚ) / 1152921504606846976, (-1403863987711551 : ℚ) / 576460752303423488⟩, ⟨(-3317106440749537 : ℚ) / 1152921504606846976, (-45926755988991 : ℚ) / 18014398509481984⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step102_accepted : step102.check = true := by
  apply step102.check_of_parts ABCFlow.Leg2Trace.Q1.step102_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1
