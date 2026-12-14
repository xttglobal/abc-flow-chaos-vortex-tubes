/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState93
import ABCFlow.Leg2Data.Q3TangentState92
import ABCFlow.Leg2Trace.Q3Step92

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step92 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step92
  inputBox := box92
  outputBox := box93
  tubeBox := ![![⟨(-75212635834169 : ℚ) / 576460752303423488, (-116622312416279 : ℚ) / 1152921504606846976⟩, ⟨(-465824136619505 : ℚ) / 576460752303423488, (-839306279796249 : ℚ) / 1152921504606846976⟩, ⟨(-961720284691119 : ℚ) / 1152921504606846976, (-436110635849595 : ℚ) / 576460752303423488⟩], ![⟨(-607091517176359 : ℚ) / 1152921504606846976, (-30397199468803 : ℚ) / 72057594037927936⟩, ⟨(-1824327347281757 : ℚ) / 576460752303423488, (-3279599702619511 : ℚ) / 1152921504606846976⟩, ⟨(-1802062307280855 : ℚ) / 576460752303423488, (-3236021772187549 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step92_accepted : step92.check = true := by
  apply step92.check_of_parts ABCFlow.Leg2Trace.Q3.step92_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3
