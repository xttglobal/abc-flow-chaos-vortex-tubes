/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState116
import ABCFlow.Leg2Data.Q1TangentState115
import ABCFlow.Leg2Trace.Q1Step115

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step115 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step115
  inputBox := box115
  outputBox := box116
  tubeBox := ![![⟨(47118265768185 : ℚ) / 576460752303423488, (114452461757461 : ℚ) / 1152921504606846976⟩, ⟨(-118889535301655 : ℚ) / 1152921504606846976, (-20823526598617 : ℚ) / 288230376151711744⟩, ⟨(-65253702735257 : ℚ) / 288230376151711744, (-125358257299025 : ℚ) / 576460752303423488⟩], ![⟨(481429095084471 : ℚ) / 1152921504606846976, (575286079475837 : ℚ) / 1152921504606846976⟩, ⟨(-413508503291167 : ℚ) / 1152921504606846976, (-250666562287159 : ℚ) / 1152921504606846976⟩, ⟨(-536195791318879 : ℚ) / 576460752303423488, (-1039577283030153 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step115_accepted : step115.check = true := by
  apply step115.check_of_parts ABCFlow.Leg2Trace.Q1.step115_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1
