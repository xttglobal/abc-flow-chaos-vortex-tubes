/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState103
import ABCFlow.Leg4Data.Q1TangentState102
import ABCFlow.Leg4Trace.Q1Step102

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step102 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step102
  inputBox := box102
  outputBox := box103
  tubeBox := ![![⟨(-217683285146889 : ℚ) / 1152921504606846976, (-96229359085085 : ℚ) / 576460752303423488⟩, ⟨(-269582786301909 : ℚ) / 288230376151711744, (-979174256051577 : ℚ) / 1152921504606846976⟩, ⟨(-1141501470716669 : ℚ) / 1152921504606846976, (-1043971441244351 : ℚ) / 1152921504606846976⟩], ![⟨(-675898184497373 : ℚ) / 1152921504606846976, (-574265879182393 : ℚ) / 1152921504606846976⟩, ⟨(-1866308233716219 : ℚ) / 576460752303423488, (-841888140615295 : ℚ) / 288230376151711744⟩, ⟨(-3851043610872971 : ℚ) / 1152921504606846976, (-3495351070849331 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step102_accepted : step102.check = true := by
  apply step102.check_of_parts ABCFlow.Leg4Trace.Q1.step102_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1
