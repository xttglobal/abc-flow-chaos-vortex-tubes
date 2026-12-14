/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState80
import ABCFlow.Leg2Data.Q3TangentState79
import ABCFlow.Leg2Trace.Q3Step79

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step79 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step79
  inputBox := box79
  outputBox := box80
  tubeBox := ![![⟨(63132416915851 : ℚ) / 576460752303423488, (69204383600511 : ℚ) / 576460752303423488⟩, ⟨(-27003336479625 : ℚ) / 144115188075855872, (-204427310604295 : ℚ) / 1152921504606846976⟩, ⟨(-107420357490527 : ℚ) / 576460752303423488, (-91828655787229 : ℚ) / 576460752303423488⟩], ![⟨(462245659904065 : ℚ) / 1152921504606846976, (538209619467249 : ℚ) / 1152921504606846976⟩, ⟨(-1029378550368705 : ℚ) / 1152921504606846976, (-125767769105833 : ℚ) / 144115188075855872⟩, ⟨(-76973179710673 : ℚ) / 144115188075855872, (-470103032406113 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step79_accepted : step79.check = true := by
  apply step79.check_of_parts ABCFlow.Leg2Trace.Q3.step79_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3
