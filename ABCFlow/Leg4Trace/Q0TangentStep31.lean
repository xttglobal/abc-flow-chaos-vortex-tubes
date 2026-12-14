/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState32
import ABCFlow.Leg4Data.Q0TangentState31
import ABCFlow.Leg4Trace.Q0Step31

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step31 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step31
  inputBox := box31
  outputBox := box32
  tubeBox := ![![⟨(8398415431223 : ℚ) / 1152921504606846976, (4822263956921 : ℚ) / 576460752303423488⟩, ⟨(-213257899527 : ℚ) / 72057594037927936, (-1358848899031 : ℚ) / 576460752303423488⟩, ⟨(6543257148569 : ℚ) / 1152921504606846976, (7336888518801 : ℚ) / 1152921504606846976⟩], ![⟨(12367703250165 : ℚ) / 1152921504606846976, (10490868582465 : ℚ) / 576460752303423488⟩, ⟨(-47984000161109 : ℚ) / 72057594037927936, (-754236689481213 : ℚ) / 1152921504606846976⟩, ⟨(-87484267710331 : ℚ) / 144115188075855872, (-692326579541295 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step31_accepted : step31.check = true := by
  apply step31.check_of_parts ABCFlow.Leg4Trace.Q0.step31_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0
