/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState120
import ABCFlow.Leg8Data.Q0TangentState119
import ABCFlow.Leg8Trace.Q0Step119

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step119 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step119
  inputBox := box119
  outputBox := box120
  tubeBox := ![![⟨(50866586684065 : ℚ) / 288230376151711744, (60739536893501 : ℚ) / 288230376151711744⟩, ⟨(4263744400509 : ℚ) / 288230376151711744, (67412174147829 : ℚ) / 1152921504606846976⟩, ⟨(-21983531630897 : ℚ) / 72057594037927936, (-80192594230799 : ℚ) / 288230376151711744⟩], ![⟨(6617858810507 : ℚ) / 9007199254740992, (1017424270148493 : ℚ) / 1152921504606846976⟩, ⟨(182691418985069 : ℚ) / 1152921504606846976, (195872486640255 : ℚ) / 576460752303423488⟩, ⟨(-86399259084559 : ℚ) / 72057594037927936, (-1225102720531371 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step119_accepted : step119.check = true := by
  apply step119.check_of_parts ABCFlow.Leg8Trace.Q0.step119_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0
