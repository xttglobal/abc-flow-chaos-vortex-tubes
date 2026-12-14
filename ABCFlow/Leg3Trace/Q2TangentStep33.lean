/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState34
import ABCFlow.Leg3Data.Q2TangentState33
import ABCFlow.Leg3Trace.Q2Step33

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step33 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step33
  inputBox := box33
  outputBox := box34
  tubeBox := ![![⟨(11767162819173 : ℚ) / 1152921504606846976, (13563414361505 : ℚ) / 1152921504606846976⟩, ⟨(-5582226489633 : ℚ) / 1152921504606846976, (-4499496195047 : ℚ) / 1152921504606846976⟩, ⟨(8758973642403 : ℚ) / 1152921504606846976, (2473813747929 : ℚ) / 288230376151711744⟩], ![⟨(41723745175179 : ℚ) / 1152921504606846976, (54184257310731 : ℚ) / 1152921504606846976⟩, ⟨(-789336952672539 : ℚ) / 1152921504606846976, (-779557742610201 : ℚ) / 1152921504606846976⟩, ⟨(-5389145001901 : ℚ) / 9007199254740992, (-683047560969981 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step33_accepted : step33.check = true := by
  apply step33.check_of_parts ABCFlow.Leg3Trace.Q2.step33_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2
