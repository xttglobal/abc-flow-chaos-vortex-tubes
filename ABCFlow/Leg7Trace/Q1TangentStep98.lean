/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState99
import ABCFlow.Leg7Data.Q1TangentState98
import ABCFlow.Leg7Trace.Q1Step98

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step98 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step98
  inputBox := box98
  outputBox := box99
  tubeBox := ![![⟨(-18201895075005 : ℚ) / 72057594037927936, (-138312127828465 : ℚ) / 576460752303423488⟩, ⟨(-171793650914413 : ℚ) / 144115188075855872, (-168300365264479 : ℚ) / 144115188075855872⟩, ⟨(-1433845602059257 : ℚ) / 1152921504606846976, (-1402732638829453 : ℚ) / 1152921504606846976⟩], ![⟨(-60291154253503 : ℚ) / 72057594037927936, (-462339509493871 : ℚ) / 576460752303423488⟩, ⟨(-152499491705369 : ℚ) / 36028797018963968, (-1187436811684983 : ℚ) / 288230376151711744⟩, ⟨(-4942598174449927 : ℚ) / 1152921504606846976, (-4796745426121329 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step98_accepted : step98.check = true := by
  apply step98.check_of_parts ABCFlow.Leg7Trace.Q1.step98_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1
