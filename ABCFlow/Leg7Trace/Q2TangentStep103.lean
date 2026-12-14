/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState104
import ABCFlow.Leg7Data.Q2TangentState103
import ABCFlow.Leg7Trace.Q2Step103

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step103 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step103
  inputBox := box103
  outputBox := box104
  tubeBox := ![![⟨(-204159767304073 : ℚ) / 1152921504606846976, (-169138854211409 : ℚ) / 1152921504606846976⟩, ⟨(-253733704238963 : ℚ) / 288230376151711744, (-899028300287031 : ℚ) / 1152921504606846976⟩, ⟨(-272424538460221 : ℚ) / 288230376151711744, (-970936965432373 : ℚ) / 1152921504606846976⟩], ![⟨(-610893869323949 : ℚ) / 1152921504606846976, (-473441339286711 : ℚ) / 1152921504606846976⟩, ⟨(-1816645802850755 : ℚ) / 576460752303423488, (-200074143056695 : ℚ) / 72057594037927936⟩, ⟨(-118001328326409 : ℚ) / 36028797018963968, (-1669981318701313 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step103_accepted : step103.check = true := by
  apply step103.check_of_parts ABCFlow.Leg7Trace.Q2.step103_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2
