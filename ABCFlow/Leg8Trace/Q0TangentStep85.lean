/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState86
import ABCFlow.Leg8Data.Q0TangentState85
import ABCFlow.Leg8Trace.Q0Step85

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step85 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step85
  inputBox := box85
  outputBox := box86
  tubeBox := ![![⟨(53386872466323 : ℚ) / 1152921504606846976, (74533233638321 : ℚ) / 1152921504606846976⟩, ⟨(-227804832560825 : ℚ) / 576460752303423488, (-100367066230697 : ℚ) / 288230376151711744⟩, ⟨(-511304631641691 : ℚ) / 1152921504606846976, (-227589406857225 : ℚ) / 576460752303423488⟩], ![⟨(99609319042023 : ℚ) / 1152921504606846976, (174978150660621 : ℚ) / 1152921504606846976⟩, ⟨(-407254225337693 : ℚ) / 288230376151711744, (-724966093948521 : ℚ) / 576460752303423488⟩, ⟨(-1566568952429687 : ℚ) / 1152921504606846976, (-1361631548496285 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step85_accepted : step85.check = true := by
  apply step85.check_of_parts ABCFlow.Leg8Trace.Q0.step85_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0
