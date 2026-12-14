/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState46
import ABCFlow.Leg8Data.Q1TangentState45
import ABCFlow.Leg8Trace.Q1Step45

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step45 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step45
  inputBox := box45
  outputBox := box46
  tubeBox := ![![⟨(87118857608209 : ℚ) / 1152921504606846976, (102059076496653 : ℚ) / 1152921504606846976⟩, ⟨(-2177248627695 : ℚ) / 36028797018963968, (-28932657356113 : ℚ) / 576460752303423488⟩, ⟨(60451747223413 : ℚ) / 1152921504606846976, (71376051311547 : ℚ) / 1152921504606846976⟩], ![⟨(420259052178435 : ℚ) / 1152921504606846976, (3892637345471 : ℚ) / 9007199254740992⟩, ⟨(-931477382160725 : ℚ) / 1152921504606846976, (-445742587103415 : ℚ) / 576460752303423488⟩, ⟨(-241613896582027 : ℚ) / 1152921504606846976, (-76576993192899 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step45_accepted : step45.check = true := by
  apply step45.check_of_parts ABCFlow.Leg8Trace.Q1.step45_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1
