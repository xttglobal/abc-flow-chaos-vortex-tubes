/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState9
import ABCFlow.Leg2Data.Q3TangentState8
import ABCFlow.Leg2Trace.Q3Step8

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step8 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step8
  inputBox := box8
  outputBox := box9
  tubeBox := ![![⟨(-186154101721 : ℚ) / 1152921504606846976, (-11748491045 : ℚ) / 1152921504606846976⟩, ⟨(-802894342289 : ℚ) / 576460752303423488, (-1456606778191 : ℚ) / 1152921504606846976⟩, ⟨(1176056452177 : ℚ) / 1152921504606846976, (1234085385313 : ℚ) / 1152921504606846976⟩], ![⟨(-311387079092815 : ℚ) / 1152921504606846976, (-286237094293941 : ℚ) / 1152921504606846976⟩, ⟨(-211941688291207 : ℚ) / 1152921504606846976, (-175220705824147 : ℚ) / 1152921504606846976⟩, ⟨(-87172306805057 : ℚ) / 576460752303423488, (-36542645732919 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step8_accepted : step8.check = true := by
  apply step8.check_of_parts ABCFlow.Leg2Trace.Q3.step8_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3
