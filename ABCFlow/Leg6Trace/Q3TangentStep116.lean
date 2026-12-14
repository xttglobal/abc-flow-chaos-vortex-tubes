/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState117
import ABCFlow.Leg6Data.Q3TangentState116
import ABCFlow.Leg6Trace.Q3Step116

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step116 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step116
  inputBox := box116
  outputBox := box117
  tubeBox := ![![⟨(-327231076484859 : ℚ) / 576460752303423488, (-8898079689933 : ℚ) / 18014398509481984⟩, ⟨(438152658672365 : ℚ) / 1152921504606846976, (519805206898559 : ℚ) / 1152921504606846976⟩, ⟨(-505741234613837 : ℚ) / 1152921504606846976, (-220984283132869 : ℚ) / 576460752303423488⟩], ![⟨(2497866793115305 : ℚ) / 1152921504606846976, (723140190311875 : ℚ) / 288230376151711744⟩, ⟨(-3074132629620015 : ℚ) / 1152921504606846976, (-1353240366284521 : ℚ) / 576460752303423488⟩, ⟨(838175379634927 : ℚ) / 576460752303423488, (1027253154719837 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step116_accepted : step116.check = true := by
  apply step116.check_of_parts ABCFlow.Leg6Trace.Q3.step116_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
