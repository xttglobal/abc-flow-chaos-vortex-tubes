/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState124
import ABCFlow.N0ReturnData.Q2TangentState123
import ABCFlow.N0ReturnTrace.Q2Step123

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step123 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step123
  inputBox := box123
  outputBox := box124
  tubeBox := ![![⟨(356334374257043 : ℚ) / 1152921504606846976, (422924071002747 : ℚ) / 1152921504606846976⟩, ⟨(217086353280677 : ℚ) / 1152921504606846976, (287039683262661 : ℚ) / 1152921504606846976⟩, ⟨(-63190925363499 : ℚ) / 144115188075855872, (-109998881373423 : ℚ) / 288230376151711744⟩], ![⟨(1561355759448829 : ℚ) / 1152921504606846976, (1873748104268355 : ℚ) / 1152921504606846976⟩, ⟨(65686842152633 : ℚ) / 72057594037927936, (1373070318808419 : ℚ) / 1152921504606846976⟩, ⟨(-2221180437015529 : ℚ) / 1152921504606846976, (-118444074733987 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step123_accepted : step123.check = true := by
  apply step123.check_of_parts ABCFlow.N0ReturnTrace.Q2.step123_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2
