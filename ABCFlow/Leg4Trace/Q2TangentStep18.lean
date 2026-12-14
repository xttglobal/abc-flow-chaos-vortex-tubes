/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState19
import ABCFlow.Leg4Data.Q2TangentState18
import ABCFlow.Leg4Trace.Q2Step18

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step18 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step18
  inputBox := box18
  outputBox := box19
  tubeBox := ![![⟨(1569719814743 : ℚ) / 1152921504606846976, (896752150449 : ℚ) / 576460752303423488⟩, ⟨(-331415871163 : ℚ) / 1152921504606846976, (-278179941085 : ℚ) / 1152921504606846976⟩, ⟨(902835130007 : ℚ) / 576460752303423488, (1974249272251 : ℚ) / 1152921504606846976⟩], ![⟨(-99512197939049 : ℚ) / 1152921504606846976, (-85318783976847 : ℚ) / 1152921504606846976⟩, ⟨(-485996946031665 : ℚ) / 1152921504606846976, (-229180885792507 : ℚ) / 576460752303423488⟩, ⟨(-454383306859895 : ℚ) / 1152921504606846976, (-213454992460481 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step18_accepted : step18.check = true := by
  apply step18.check_of_parts ABCFlow.Leg4Trace.Q2.step18_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2
