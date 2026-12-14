/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState126
import ABCFlow.Leg2Data.Q0TangentState125
import ABCFlow.Leg2Trace.Q0Step125

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step125 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step125
  inputBox := box125
  outputBox := box126
  tubeBox := ![![⟨(111775087583659 : ℚ) / 288230376151711744, (524761706759329 : ℚ) / 1152921504606846976⟩, ⟨(323258995579055 : ℚ) / 1152921504606846976, (399085983546099 : ℚ) / 1152921504606846976⟩, ⟨(-298318420681371 : ℚ) / 576460752303423488, (-260028032953663 : ℚ) / 576460752303423488⟩], ![⟨(1041920557748977 : ℚ) / 576460752303423488, (2475068128102565 : ℚ) / 1152921504606846976⟩, ⟨(803250420277619 : ℚ) / 576460752303423488, (991832277732429 : ℚ) / 576460752303423488⟩, ⟨(-2821701810393541 : ℚ) / 1152921504606846976, (-1209776721053915 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step125_accepted : step125.check = true := by
  apply step125.check_of_parts ABCFlow.Leg2Trace.Q0.step125_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0
