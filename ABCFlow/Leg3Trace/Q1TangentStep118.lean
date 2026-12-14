/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState119
import ABCFlow.Leg3Data.Q1TangentState118
import ABCFlow.Leg3Trace.Q1Step118

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step118 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step118
  inputBox := box118
  outputBox := box119
  tubeBox := ![![⟨(17884364627609 : ℚ) / 144115188075855872, (170474672567289 : ℚ) / 1152921504606846976⟩, ⟨(-11048353723007 : ℚ) / 576460752303423488, (7824281765593 : ℚ) / 576460752303423488⟩, ⟨(-134497505519541 : ℚ) / 576460752303423488, (-31432070912789 : ℚ) / 144115188075855872⟩], ![⟨(722201047298481 : ℚ) / 1152921504606846976, (431146234993255 : ℚ) / 576460752303423488⟩, ⟨(528567516333 : ℚ) / 72057594037927936, (194118276421869 : ℚ) / 1152921504606846976⟩, ⟨(-623758060407701 : ℚ) / 576460752303423488, (-566608237090829 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step118_accepted : step118.check = true := by
  apply step118.check_of_parts ABCFlow.Leg3Trace.Q1.step118_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1
