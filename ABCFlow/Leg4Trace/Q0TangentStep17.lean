/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState18
import ABCFlow.Leg4Data.Q0TangentState17
import ABCFlow.Leg4Trace.Q0Step17

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step17 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step17
  inputBox := box17
  outputBox := box18
  tubeBox := ![![⟨(341139901959 : ℚ) / 288230376151711744, (785137548131 : ℚ) / 576460752303423488⟩, ⟨(-191529481249 : ℚ) / 576460752303423488, (-78270442167 : ℚ) / 288230376151711744⟩, ⟨(1658088030575 : ℚ) / 1152921504606846976, (903293443567 : ℚ) / 576460752303423488⟩], ![⟨(-28453983091597 : ℚ) / 288230376151711744, (-48994726078225 : ℚ) / 576460752303423488⟩, ⟨(-114583668845609 : ℚ) / 288230376151711744, (-107735251432863 : ℚ) / 288230376151711744⟩, ⟨(-106736579588141 : ℚ) / 288230376151711744, (-199717871868551 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step17_accepted : step17.check = true := by
  apply step17.check_of_parts ABCFlow.Leg4Trace.Q0.step17_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0
