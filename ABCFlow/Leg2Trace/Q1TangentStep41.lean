/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState42
import ABCFlow.Leg2Data.Q1TangentState41
import ABCFlow.Leg2Trace.Q1Step41

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step41 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step41
  inputBox := box41
  outputBox := box42
  tubeBox := ![![⟨(5144224623083 : ℚ) / 144115188075855872, (24016801385539 : ℚ) / 576460752303423488⟩, ⟨(-29181568630631 : ℚ) / 1152921504606846976, (-24132391750143 : ℚ) / 1152921504606846976⟩, ⟨(14067076404669 : ℚ) / 576460752303423488, (16440684692409 : ℚ) / 576460752303423488⟩], ![⟨(107022520528853 : ℚ) / 576460752303423488, (254980065266897 : ℚ) / 1152921504606846976⟩, ⟨(-823577833756745 : ℚ) / 1152921504606846976, (-203301175715231 : ℚ) / 288230376151711744⟩, ⟨(-489402611224003 : ℚ) / 1152921504606846976, (-436786641755309 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step41_accepted : step41.check = true := by
  apply step41.check_of_parts ABCFlow.Leg2Trace.Q1.step41_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1
