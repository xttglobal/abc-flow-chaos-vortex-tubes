/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState101
import ABCFlow.Leg7Data.Q2TangentState100
import ABCFlow.Leg7Trace.Q2Step100

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step100 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step100
  inputBox := box100
  outputBox := box101
  tubeBox := ![![⟨(-277516611936009 : ℚ) / 1152921504606846976, (-256395556071565 : ℚ) / 1152921504606846976⟩, ⟨(-81400846307639 : ℚ) / 72057594037927936, (-151243565857043 : ℚ) / 144115188075855872⟩, ⟨(-1370722577936773 : ℚ) / 1152921504606846976, (-160366731119375 : ℚ) / 144115188075855872⟩], ![⟨(-905500611762941 : ℚ) / 1152921504606846976, (-202132835579505 : ℚ) / 288230376151711744⟩, ⟨(-4646952569356311 : ℚ) / 1152921504606846976, (-4291928453064093 : ℚ) / 1152921504606846976⟩, ⟨(-1187160709371995 : ℚ) / 288230376151711744, (-68975630590567 : ℚ) / 18014398509481984⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step100_accepted : step100.check = true := by
  apply step100.check_of_parts ABCFlow.Leg7Trace.Q2.step100_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2
