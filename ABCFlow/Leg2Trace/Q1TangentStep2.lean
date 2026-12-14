/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState3
import ABCFlow.Leg2Trace.Q1TangentStep1
import ABCFlow.Leg2Trace.Q1Step2

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step2 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step2
  inputBox := box2
  outputBox := box3
  tubeBox := ![![⟨(-726137282065 : ℚ) / 1152921504606846976, (-347196215087 : ℚ) / 576460752303423488⟩, ⟨(-1854333672477 : ℚ) / 1152921504606846976, (-883891502663 : ℚ) / 576460752303423488⟩, ⟨(417215276281 : ℚ) / 1152921504606846976, (19648829109 : ℚ) / 36028797018963968⟩], ![⟨(-47371287989675 : ℚ) / 144115188075855872, (-376937512115859 : ℚ) / 1152921504606846976⟩, ⟨(18737256550413 : ℚ) / 576460752303423488, (43031433265963 : ℚ) / 576460752303423488⟩, ⟨(-9797385092431 : ℚ) / 288230376151711744, (-25178817235679 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step2_accepted : step2.check = true := by
  apply step2.check_of_parts ABCFlow.Leg2Trace.Q1.step2_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1
