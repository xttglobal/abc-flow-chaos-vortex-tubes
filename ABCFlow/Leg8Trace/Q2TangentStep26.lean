/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState27
import ABCFlow.Leg8Data.Q2TangentState26
import ABCFlow.Leg8Trace.Q2Step26

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step26 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step26
  inputBox := box26
  outputBox := box27
  tubeBox := ![![⟨(5635303384607 : ℚ) / 1152921504606846976, (6409046283379 : ℚ) / 1152921504606846976⟩, ⟨(-654559064339 : ℚ) / 576460752303423488, (-503397420421 : ℚ) / 576460752303423488⟩, ⟨(5029973722049 : ℚ) / 1152921504606846976, (5563730192145 : ℚ) / 1152921504606846976⟩], ![⟨(-19303313295567 : ℚ) / 1152921504606846976, (-11439717524187 : ℚ) / 1152921504606846976⟩, ⟨(-87064129499175 : ℚ) / 144115188075855872, (-672047342573889 : ℚ) / 1152921504606846976⟩, ⟨(-323973031449291 : ℚ) / 576460752303423488, (-626402031069103 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step26_accepted : step26.check = true := by
  apply step26.check_of_parts ABCFlow.Leg8Trace.Q2.step26_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2
