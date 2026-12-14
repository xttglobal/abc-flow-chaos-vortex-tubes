/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState11
import ABCFlow.Leg4Data.Q3TangentState10
import ABCFlow.Leg4Trace.Q3Step10

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step10 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step10
  inputBox := box10
  outputBox := box11
  tubeBox := ![![⟨(145727736083 : ℚ) / 1152921504606846976, (311894080543 : ℚ) / 1152921504606846976⟩, ⟨(-285732623635 : ℚ) / 288230376151711744, (-1001527917697 : ℚ) / 1152921504606846976⟩, ⟨(552818475521 : ℚ) / 576460752303423488, (1143823540977 : ℚ) / 1152921504606846976⟩], ![⟨(-261004497544219 : ℚ) / 1152921504606846976, (-234904573017329 : ℚ) / 1152921504606846976⟩, ⟨(-270110603349881 : ℚ) / 1152921504606846976, (-59798662140827 : ℚ) / 288230376151711744⟩, ⟨(-232511327316673 : ℚ) / 1152921504606846976, (-101809516447341 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step10_accepted : step10.check = true := by
  apply step10.check_of_parts ABCFlow.Leg4Trace.Q3.step10_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3
