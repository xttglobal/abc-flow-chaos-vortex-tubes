/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState111
import ABCFlow.Leg4Data.Q0TangentState110
import ABCFlow.Leg4Trace.Q0Step110

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step110 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step110
  inputBox := box110
  outputBox := box111
  tubeBox := ![![⟨(-7588660068941 : ℚ) / 576460752303423488, (1912579101045 : ℚ) / 288230376151711744⟩, ⟨(-210746213242527 : ℚ) / 576460752303423488, (-358450395407093 : ℚ) / 1152921504606846976⟩, ⟨(-240704701356477 : ℚ) / 576460752303423488, (-26265627385199 : ℚ) / 72057594037927936⟩], ![⟨(44900326643135 : ℚ) / 1152921504606846976, (62714154265647 : ℚ) / 576460752303423488⟩, ⟨(-1459222897931321 : ℚ) / 1152921504606846976, (-1227971730330239 : ℚ) / 1152921504606846976⟩, ⟨(-1630746510168547 : ℚ) / 1152921504606846976, (-708502378790011 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step110_accepted : step110.check = true := by
  apply step110.check_of_parts ABCFlow.Leg4Trace.Q0.step110_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0
