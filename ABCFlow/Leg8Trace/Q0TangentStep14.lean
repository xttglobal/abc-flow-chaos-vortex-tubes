/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState15
import ABCFlow.Leg8Data.Q0TangentState14
import ABCFlow.Leg8Trace.Q0Step14

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step14 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step14
  inputBox := box14
  outputBox := box15
  tubeBox := ![![⟨(1066859982123 : ℚ) / 1152921504606846976, (1294279929637 : ℚ) / 1152921504606846976⟩, ⟨(-103611816381 : ℚ) / 144115188075855872, (-679439971757 : ℚ) / 1152921504606846976⟩, ⟨(1733214181431 : ℚ) / 1152921504606846976, (926992481791 : ℚ) / 576460752303423488⟩], ![⟨(-82960106593941 : ℚ) / 576460752303423488, (-36081775153133 : ℚ) / 288230376151711744⟩, ⟨(-377664306999335 : ℚ) / 1152921504606846976, (-87730035157417 : ℚ) / 288230376151711744⟩, ⟨(-344452419859265 : ℚ) / 1152921504606846976, (-316502810926677 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step14_accepted : step14.check = true := by
  apply step14.check_of_parts ABCFlow.Leg8Trace.Q0.step14_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0
