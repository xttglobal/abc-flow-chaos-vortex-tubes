/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState100
import ABCFlow.Leg8Data.Q2TangentState99
import ABCFlow.Leg8Trace.Q2Step99

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step99 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step99
  inputBox := box99
  outputBox := box100
  tubeBox := ![![⟨(-131523213690269 : ℚ) / 576460752303423488, (-243317996805361 : ℚ) / 1152921504606846976⟩, ⟨(-1229153924673715 : ℚ) / 1152921504606846976, (-1142568581913777 : ℚ) / 1152921504606846976⟩, ⟨(-1294437989239267 : ℚ) / 1152921504606846976, (-1212346558381559 : ℚ) / 1152921504606846976⟩], ![⟨(-819286786714485 : ℚ) / 1152921504606846976, (-733860298133697 : ℚ) / 1152921504606846976⟩, ⟨(-2093147861239279 : ℚ) / 576460752303423488, (-3871917851448725 : ℚ) / 1152921504606846976⟩, ⟨(-4283517014395151 : ℚ) / 1152921504606846976, (-3988555648834535 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step99_accepted : step99.check = true := by
  apply step99.check_of_parts ABCFlow.Leg8Trace.Q2.step99_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2
