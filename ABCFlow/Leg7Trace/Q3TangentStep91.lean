/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState92
import ABCFlow.Leg7Data.Q3TangentState91
import ABCFlow.Leg7Trace.Q3Step91

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step91 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step91
  inputBox := box91
  outputBox := box92
  tubeBox := ![![⟨(-25263957071743 : ℚ) / 288230376151711744, (-15432559751809 : ℚ) / 288230376151711744⟩, ⟨(-912140189023145 : ℚ) / 1152921504606846976, (-805351052761663 : ℚ) / 1152921504606846976⟩, ⟨(-954514323193003 : ℚ) / 1152921504606846976, (-426354480564525 : ℚ) / 576460752303423488⟩], ![⟨(-420264052541295 : ℚ) / 1152921504606846976, (-290444662450513 : ℚ) / 1152921504606846976⟩, ⟨(-3312158419689339 : ℚ) / 1152921504606846976, (-2920234451589703 : ℚ) / 1152921504606846976⟩, ⟨(-3257923075998747 : ℚ) / 1152921504606846976, (-1435547422057437 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step91_accepted : step91.check = true := by
  apply step91.check_of_parts ABCFlow.Leg7Trace.Q3.step91_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3
