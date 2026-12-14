/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState77
import ABCFlow.Leg8Data.Q0TangentState76
import ABCFlow.Leg8Trace.Q0Step76

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step76 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step76
  inputBox := box76
  outputBox := box77
  tubeBox := ![![⟨(92786731044225 : ℚ) / 576460752303423488, (102972522481809 : ℚ) / 576460752303423488⟩, ⟨(-116433456135461 : ℚ) / 576460752303423488, (-222978504786145 : ℚ) / 1152921504606846976⟩, ⟨(-4390459442239 : ℚ) / 36028797018963968, (-51147952171283 : ℚ) / 576460752303423488⟩], ![⟨(84245043992717 : ℚ) / 144115188075855872, (791192581286909 : ℚ) / 1152921504606846976⟩, ⟨(-1123467691401703 : ℚ) / 1152921504606846976, (-1032858418221763 : ℚ) / 1152921504606846976⟩, ⟨(-91118213044245 : ℚ) / 576460752303423488, (-6709482806935 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step76_accepted : step76.check = true := by
  apply step76.check_of_parts ABCFlow.Leg8Trace.Q0.step76_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0
