/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState77
import ABCFlow.Leg8Data.Q3TangentState76
import ABCFlow.Leg8Trace.Q3Step76

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step76 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step76
  inputBox := box76
  outputBox := box77
  tubeBox := ![![⟨(93241542471383 : ℚ) / 576460752303423488, (103503170992141 : ℚ) / 576460752303423488⟩, ⟨(-233708354128727 : ℚ) / 1152921504606846976, (-223631282953341 : ℚ) / 1152921504606846976⟩, ⟨(-17490805935745 : ℚ) / 144115188075855872, (-101559822920477 : ℚ) / 1152921504606846976⟩], ![⟨(685568124844771 : ℚ) / 1152921504606846976, (402246748507847 : ℚ) / 576460752303423488⟩, ⟨(-1137915557843631 : ℚ) / 1152921504606846976, (-522942500808379 : ℚ) / 576460752303423488⟩, ⟨(-92286599167791 : ℚ) / 576460752303423488, (-3352936250455 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step76_accepted : step76.check = true := by
  apply step76.check_of_parts ABCFlow.Leg8Trace.Q3.step76_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3
