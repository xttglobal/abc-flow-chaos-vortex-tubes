/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState125
import ABCFlow.Leg8Data.Q2TangentState124
import ABCFlow.Leg8Trace.Q2Step124

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step124 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step124
  inputBox := box124
  outputBox := box125
  tubeBox := ![![⟨(437441948839071 : ℚ) / 1152921504606846976, (518388640852399 : ℚ) / 1152921504606846976⟩, ⟨(146016879492321 : ℚ) / 576460752303423488, (187059864618181 : ℚ) / 576460752303423488⟩, ⟨(-604568634582785 : ℚ) / 1152921504606846976, (-524255328462541 : ℚ) / 1152921504606846976⟩], ![⟨(1800382306637761 : ℚ) / 1152921504606846976, (2159823790407067 : ℚ) / 1152921504606846976⟩, ⟨(1301828676756617 : ℚ) / 1152921504606846976, (830263129722755 : ℚ) / 576460752303423488⟩, ⟨(-1255862972160305 : ℚ) / 576460752303423488, (-1068689388464993 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step124_accepted : step124.check = true := by
  apply step124.check_of_parts ABCFlow.Leg8Trace.Q2.step124_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2
