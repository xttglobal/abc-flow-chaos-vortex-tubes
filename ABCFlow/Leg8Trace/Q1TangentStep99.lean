/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState100
import ABCFlow.Leg8Data.Q1TangentState99
import ABCFlow.Leg8Trace.Q1Step99

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step99 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step99
  inputBox := box99
  outputBox := box100
  tubeBox := ![![⟨(-32836750946537 : ℚ) / 144115188075855872, (-242915712752741 : ℚ) / 1152921504606846976⟩, ⟨(-1227395784739857 : ℚ) / 1152921504606846976, (-1140718492019907 : ℚ) / 1152921504606846976⟩, ⟨(-1292677957381781 : ℚ) / 1152921504606846976, (-1210468206251629 : ℚ) / 1152921504606846976⟩], ![⟨(-407219394720371 : ℚ) / 576460752303423488, (-364583762013997 : ℚ) / 576460752303423488⟩, ⟨(-4163555085966787 : ℚ) / 1152921504606846976, (-3850123126363695 : ℚ) / 1152921504606846976⟩, ⟨(-4260057839432273 : ℚ) / 1152921504606846976, (-30983545115321 : ℚ) / 9007199254740992⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step99_accepted : step99.check = true := by
  apply step99.check_of_parts ABCFlow.Leg8Trace.Q1.step99_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1
