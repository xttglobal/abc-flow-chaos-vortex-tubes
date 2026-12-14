/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState42
import ABCFlow.Leg8Data.Q2TangentState41
import ABCFlow.Leg8Trace.Q2Step41

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step41 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step41
  inputBox := box41
  outputBox := box42
  tubeBox := ![![⟨(23375347147601 : ℚ) / 576460752303423488, (6819862881923 : ℚ) / 144115188075855872⟩, ⟨(-33044697855527 : ℚ) / 1152921504606846976, (-27327152389137 : ℚ) / 1152921504606846976⟩, ⟨(3991150221851 : ℚ) / 144115188075855872, (37306860808593 : ℚ) / 1152921504606846976⟩], ![⟨(834087334549 : ℚ) / 4503599627370496, (15897094639851 : ℚ) / 72057594037927936⟩, ⟨(-12990581537821 : ℚ) / 18014398509481984, (-410585044648965 : ℚ) / 576460752303423488⟩, ⟨(-499003611064643 : ℚ) / 1152921504606846976, (-446532792808421 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step41_accepted : step41.check = true := by
  apply step41.check_of_parts ABCFlow.Leg8Trace.Q2.step41_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2
