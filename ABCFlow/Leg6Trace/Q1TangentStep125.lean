/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState126
import ABCFlow.Leg6Data.Q1TangentState125
import ABCFlow.Leg6Trace.Q1Step125

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step125 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step125
  inputBox := box125
  outputBox := box126
  tubeBox := ![![⟨(-968289588481373 : ℚ) / 1152921504606846976, (-899263082768185 : ℚ) / 1152921504606846976⟩, ⟨(207575446822929 : ℚ) / 288230376151711744, (888442503349081 : ℚ) / 1152921504606846976⟩, ⟨(-688263084673483 : ℚ) / 1152921504606846976, (-612692602590665 : ℚ) / 1152921504606846976⟩], ![⟨(3834106115633057 : ℚ) / 1152921504606846976, (4197957448129947 : ℚ) / 1152921504606846976⟩, ⟨(-4559611995158185 : ℚ) / 1152921504606846976, (-2113236458937321 : ℚ) / 576460752303423488⟩, ⟨(1610102819824953 : ℚ) / 576460752303423488, (3521112092294831 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step125_accepted : step125.check = true := by
  apply step125.check_of_parts ABCFlow.Leg6Trace.Q1.step125_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
