/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState106
import ABCFlow.Leg2Data.Q2TangentState105
import ABCFlow.Leg2Trace.Q2Step105

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step105 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step105
  inputBox := box105
  outputBox := box106
  tubeBox := ![![⟨(-87664868616703 : ℚ) / 1152921504606846976, (-30264201743383 : ℚ) / 576460752303423488⟩, ⟨(-289411373941829 : ℚ) / 576460752303423488, (-498606488830437 : ℚ) / 1152921504606846976⟩, ⟨(-633443943813687 : ℚ) / 1152921504606846976, (-549879774282335 : ℚ) / 1152921504606846976⟩], ![⟨(-226500081333017 : ℚ) / 1152921504606846976, (-29058386538435 : ℚ) / 288230376151711744⟩, ⟨(-1130850441174303 : ℚ) / 576460752303423488, (-1939241390657175 : ℚ) / 1152921504606846976⟩, ⟨(-2392777153026781 : ℚ) / 1152921504606846976, (-2065886442820225 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step105_accepted : step105.check = true := by
  apply step105.check_of_parts ABCFlow.Leg2Trace.Q2.step105_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2
