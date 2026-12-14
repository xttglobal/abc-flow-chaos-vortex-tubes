/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState5
import ABCFlow.Leg6Data.Q2TangentState4
import ABCFlow.Leg6Trace.Q2Step4

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step4 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step4
  inputBox := box4
  outputBox := box5
  tubeBox := ![![⟨(-12936390689691 : ℚ) / 1152921504606846976, (-12665662935643 : ℚ) / 1152921504606846976⟩, ⟨(-6681347428601 : ℚ) / 1152921504606846976, (-5376629722473 : ℚ) / 1152921504606846976⟩, ⟨(1039223306297 : ℚ) / 1152921504606846976, (1251917832195 : ℚ) / 1152921504606846976⟩], ![⟨(-6360351843041 : ℚ) / 576460752303423488, (-4312314788473 : ℚ) / 576460752303423488⟩, ⟨(106495646284185 : ℚ) / 1152921504606846976, (108844777050995 : ℚ) / 1152921504606846976⟩, ⟨(52729431028061 : ℚ) / 1152921504606846976, (16674078836449 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step4_accepted : step4.check = true := by
  apply step4.check_of_parts ABCFlow.Leg6Trace.Q2.step4_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
