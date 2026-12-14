/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState117
import ABCFlow.Leg8Data.Q2TangentState116
import ABCFlow.Leg8Trace.Q2Step116

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step116 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step116
  inputBox := box116
  outputBox := box117
  tubeBox := ![![⟨(63251617682581 : ℚ) / 576460752303423488, (152738391021175 : ℚ) / 1152921504606846976⟩, ⟨(-52006875170513 : ℚ) / 576460752303423488, (-61528662216669 : ℚ) / 1152921504606846976⟩, ⟨(-298950745393177 : ℚ) / 1152921504606846976, (-291754080137715 : ℚ) / 1152921504606846976⟩], ![⟨(277320187136829 : ℚ) / 576460752303423488, (664547941968005 : ℚ) / 1152921504606846976⟩, ⟨(-294536622187669 : ℚ) / 1152921504606846976, (-120948216077117 : ℚ) / 1152921504606846976⟩, ⟨(-1121025022546247 : ℚ) / 1152921504606846976, (-531389507735627 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step116_accepted : step116.check = true := by
  apply step116.check_of_parts ABCFlow.Leg8Trace.Q2.step116_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2
