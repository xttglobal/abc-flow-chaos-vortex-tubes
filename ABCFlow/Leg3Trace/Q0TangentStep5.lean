/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState6
import ABCFlow.Leg3Data.Q0TangentState5
import ABCFlow.Leg3Trace.Q0Step5

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step5 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step5
  inputBox := box5
  outputBox := box6
  tubeBox := ![![⟨(-266591256911 : ℚ) / 576460752303423488, (-109425515135 : ℚ) / 288230376151711744⟩, ⟨(-434469291365 : ℚ) / 288230376151711744, (-422756327463 : ℚ) / 288230376151711744⟩, ⟨(427042267193 : ℚ) / 576460752303423488, (493631424569 : ℚ) / 576460752303423488⟩], ![⟨(-182518294408819 : ℚ) / 576460752303423488, (-175728360145933 : ℚ) / 576460752303423488⟩, ⟨(-12671435169363 : ℚ) / 144115188075855872, (-13698040156611 : ℚ) / 288230376151711744⟩, ⟨(-23881017789213 : ℚ) / 288230376151711744, (-18461045016649 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step5_accepted : step5.check = true := by
  apply step5.check_of_parts ABCFlow.Leg3Trace.Q0.step5_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0
