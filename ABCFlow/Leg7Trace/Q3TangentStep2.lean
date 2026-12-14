/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState3
import ABCFlow.Leg7Trace.Q3TangentStep1
import ABCFlow.Leg7Trace.Q3Step2

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step2 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step2
  inputBox := box2
  outputBox := box3
  tubeBox := ![![⟨(-406424765481 : ℚ) / 576460752303423488, (-778416117195 : ℚ) / 1152921504606846976⟩, ⟨(-506951881195 : ℚ) / 288230376151711744, (-1930719397765 : ℚ) / 1152921504606846976⟩, ⟨(451758137465 : ℚ) / 1152921504606846976, (340491657925 : ℚ) / 576460752303423488⟩], ![⟨(-376704267215181 : ℚ) / 1152921504606846976, (-46862318011921 : ℚ) / 144115188075855872⟩, ⟨(41301973851429 : ℚ) / 1152921504606846976, (2800578230915 : ℚ) / 36028797018963968⟩, ⟨(-43407244071059 : ℚ) / 1152921504606846976, (-28033022247397 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step2_accepted : step2.check = true := by
  apply step2.check_of_parts ABCFlow.Leg7Trace.Q3.step2_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3
