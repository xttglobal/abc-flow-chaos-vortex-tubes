/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState105
import ABCFlow.Leg8Data.Q3TangentState104
import ABCFlow.Leg8Trace.Q3Step104

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step104 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step104
  inputBox := box104
  outputBox := box105
  tubeBox := ![![⟨(-133429667267027 : ℚ) / 1152921504606846976, (-50289043089269 : ℚ) / 576460752303423488⟩, ⟨(-382562567453635 : ℚ) / 576460752303423488, (-662935606817879 : ℚ) / 1152921504606846976⟩, ⟨(-831341722341869 : ℚ) / 1152921504606846976, (-181352324880343 : ℚ) / 288230376151711744⟩], ![⟨(-343101637636617 : ℚ) / 1152921504606846976, (-223277022071941 : ℚ) / 1152921504606846976⟩, ⟨(-2631649478028373 : ℚ) / 1152921504606846976, (-2270082896820959 : ℚ) / 1152921504606846976⟩, ⟨(-2765335347664513 : ℚ) / 1152921504606846976, (-1199128895946255 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step104_accepted : step104.check = true := by
  apply step104.check_of_parts ABCFlow.Leg8Trace.Q3.step104_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3
