/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState114
import ABCFlow.Leg2Data.Q3TangentState113
import ABCFlow.Leg2Trace.Q3Step113

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step113 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step113
  inputBox := box113
  outputBox := box114
  tubeBox := ![![⟨(62550900051325 : ℚ) / 1152921504606846976, (2493651893839 : ℚ) / 36028797018963968⟩, ⟨(-185881632148409 : ℚ) / 1152921504606846976, (-74239467562123 : ℚ) / 576460752303423488⟩, ⟨(-282614378261453 : ℚ) / 1152921504606846976, (-130498331937877 : ℚ) / 576460752303423488⟩], ![⟨(354890493638379 : ℚ) / 1152921504606846976, (13458126268683 : ℚ) / 36028797018963968⟩, ⟨(-175604480980007 : ℚ) / 288230376151711744, (-134583087975849 : ℚ) / 288230376151711744⟩, ⟨(-1130412270531987 : ℚ) / 1152921504606846976, (-1051191294695459 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step113_accepted : step113.check = true := by
  apply step113.check_of_parts ABCFlow.Leg2Trace.Q3.step113_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3
