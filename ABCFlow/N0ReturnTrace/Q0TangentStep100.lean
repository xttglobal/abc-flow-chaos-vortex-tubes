/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState101
import ABCFlow.N0ReturnData.Q0TangentState100
import ABCFlow.N0ReturnTrace.Q0Step100

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step100 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step100
  inputBox := box100
  outputBox := box101
  tubeBox := ![![⟨(-226163693544149 : ℚ) / 1152921504606846976, (-50226224987331 : ℚ) / 288230376151711744⟩, ⟨(-265139322471201 : ℚ) / 288230376151711744, (-964069512313857 : ℚ) / 1152921504606846976⟩, ⟨(-1125820833896819 : ℚ) / 1152921504606846976, (-1030787836248307 : ℚ) / 1152921504606846976⟩], ![⟨(-5649154440477 : ℚ) / 9007199254740992, (-617634476355159 : ℚ) / 1152921504606846976⟩, ⟨(-3810248482584587 : ℚ) / 1152921504606846976, (-3447514677825599 : ℚ) / 1152921504606846976⟩, ⟨(-981788440193369 : ℚ) / 288230376151711744, (-1787089809841811 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step100_accepted : step100.check = true := by
  apply step100.check_of_parts ABCFlow.N0ReturnTrace.Q0.step100_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0
