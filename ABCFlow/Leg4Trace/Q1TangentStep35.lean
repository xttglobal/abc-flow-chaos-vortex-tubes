/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState36
import ABCFlow.Leg4Data.Q1TangentState35
import ABCFlow.Leg4Trace.Q1Step35

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step35 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step35
  inputBox := box35
  outputBox := box36
  tubeBox := ![![⟨(7372096282193 : ℚ) / 576460752303423488, (17057980933675 : ℚ) / 1152921504606846976⟩, ⟨(-7966269578151 : ℚ) / 1152921504606846976, (-3242982528365 : ℚ) / 576460752303423488⟩, ⟨(5287140621309 : ℚ) / 576460752303423488, (12056817915685 : ℚ) / 1152921504606846976⟩], ![⟨(13052605014087 : ℚ) / 288230376151711744, (32886552661535 : ℚ) / 576460752303423488⟩, ⟨(-196678672474125 : ℚ) / 288230376151711744, (-782547154748615 : ℚ) / 1152921504606846976⟩, ⟨(-682784835722163 : ℚ) / 1152921504606846976, (-667998930657439 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step35_accepted : step35.check = true := by
  apply step35.check_of_parts ABCFlow.Leg4Trace.Q1.step35_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1
