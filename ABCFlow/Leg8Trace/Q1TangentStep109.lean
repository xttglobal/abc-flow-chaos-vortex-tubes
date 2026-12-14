/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState110
import ABCFlow.Leg8Data.Q1TangentState109
import ABCFlow.Leg8Trace.Q1Step109

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step109 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step109
  inputBox := box109
  outputBox := box110
  tubeBox := ![![⟨(-3961131299499 : ℚ) / 1152921504606846976, (19032080431285 : ℚ) / 1152921504606846976⟩, ⟨(-399036105871285 : ℚ) / 1152921504606846976, (-169355648809677 : ℚ) / 576460752303423488⟩, ⟨(-462074378435873 : ℚ) / 1152921504606846976, (-12642607788895 : ℚ) / 36028797018963968⟩], ![⟨(25129667884139 : ℚ) / 288230376151711744, (89946891247821 : ℚ) / 576460752303423488⟩, ⟨(-170340244101487 : ℚ) / 144115188075855872, (-572469226198821 : ℚ) / 576460752303423488⟩, ⟨(-48256590874399 : ℚ) / 36028797018963968, (-2637193334927 : ℚ) / 2251799813685248⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step109_accepted : step109.check = true := by
  apply step109.check_of_parts ABCFlow.Leg8Trace.Q1.step109_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1
