/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState77
import ABCFlow.Leg2Data.Q2TangentState76
import ABCFlow.Leg2Trace.Q2Step76

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step76 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step76
  inputBox := box76
  outputBox := box77
  tubeBox := ![![⟨(80100978661097 : ℚ) / 576460752303423488, (177622072657761 : ℚ) / 1152921504606846976⟩, ⟨(-201738296614145 : ℚ) / 1152921504606846976, (-193575045189795 : ℚ) / 1152921504606846976⟩, ⟨(-31067303763559 : ℚ) / 288230376151711744, (-91271913508289 : ℚ) / 1152921504606846976⟩], ![⟨(666348120990229 : ℚ) / 1152921504606846976, (390626180864211 : ℚ) / 576460752303423488⟩, ⟨(-1113094779460523 : ℚ) / 1152921504606846976, (-1025406351090449 : ℚ) / 1152921504606846976⟩, ⟨(-97206325890081 : ℚ) / 576460752303423488, (-13710347387113 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step76_accepted : step76.check = true := by
  apply step76.check_of_parts ABCFlow.Leg2Trace.Q2.step76_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2
