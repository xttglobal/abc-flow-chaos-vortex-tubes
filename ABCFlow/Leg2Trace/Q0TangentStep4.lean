/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState5
import ABCFlow.Leg2Data.Q0TangentState4
import ABCFlow.Leg2Trace.Q0Step4

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step4 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step4
  inputBox := box4
  outputBox := box5
  tubeBox := ![![⟨(-322870038151 : ℚ) / 576460752303423488, (-142996689355 : ℚ) / 288230376151711744⟩, ⟨(-1887366226757 : ℚ) / 1152921504606846976, (-1853189570471 : ℚ) / 1152921504606846976⟩, ⟨(775896739901 : ℚ) / 1152921504606846976, (949358787333 : ℚ) / 1152921504606846976⟩], ![⟨(-373613808684901 : ℚ) / 1152921504606846976, (-182501737518629 : ℚ) / 576460752303423488⟩, ⟨(-57433760462695 : ℚ) / 1152921504606846976, (-2297672123347 : ℚ) / 288230376151711744⟩, ⟨(-73854278166227 : ℚ) / 1152921504606846976, (-13779560208553 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step4_accepted : step4.check = true := by
  apply step4.check_of_parts ABCFlow.Leg2Trace.Q0.step4_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0
