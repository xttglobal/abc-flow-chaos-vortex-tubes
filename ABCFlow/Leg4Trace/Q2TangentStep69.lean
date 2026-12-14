/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState70
import ABCFlow.Leg4Data.Q2TangentState69
import ABCFlow.Leg4Trace.Q2Step69

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step69 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step69
  inputBox := box69
  outputBox := box70
  tubeBox := ![![⟨(402596424911953 : ℚ) / 1152921504606846976, (459574657943327 : ℚ) / 1152921504606846976⟩, ⟨(-446677074781357 : ℚ) / 1152921504606846976, (-392732651110325 : ℚ) / 1152921504606846976⟩, ⟨(225602552620971 : ℚ) / 1152921504606846976, (143907881129897 : ℚ) / 576460752303423488⟩], ![⟨(2037278299106939 : ℚ) / 1152921504606846976, (1188446568364623 : ℚ) / 576460752303423488⟩, ⟨(-656484957335731 : ℚ) / 288230376151711744, (-142980472723151 : ℚ) / 72057594037927936⟩, ⟨(1566694019833767 : ℚ) / 1152921504606846976, (947990721460647 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step69_accepted : step69.check = true := by
  apply step69.check_of_parts ABCFlow.Leg4Trace.Q2.step69_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2
