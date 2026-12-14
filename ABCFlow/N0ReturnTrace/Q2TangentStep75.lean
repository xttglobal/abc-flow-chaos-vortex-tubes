/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState76
import ABCFlow.N0ReturnData.Q2TangentState75
import ABCFlow.N0ReturnTrace.Q2Step75

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step75 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step75
  inputBox := box75
  outputBox := box76
  tubeBox := ![![⟨(186943860870401 : ℚ) / 1152921504606846976, (104442623406781 : ℚ) / 576460752303423488⟩, ⟨(-112374757337945 : ℚ) / 576460752303423488, (-210608949948459 : ℚ) / 1152921504606846976⟩, ⟨(-100677021579281 : ℚ) / 1152921504606846976, (-7886062914725 : ℚ) / 144115188075855872⟩], ![⟨(378151902059815 : ℚ) / 576460752303423488, (111418747852117 : ℚ) / 144115188075855872⟩, ⟨(-1195424868229087 : ℚ) / 1152921504606846976, (-1079259701930601 : ℚ) / 1152921504606846976⟩, ⟨(-44866675978123 : ℚ) / 1152921504606846976, (136668430560161 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step75_accepted : step75.check = true := by
  apply step75.check_of_parts ABCFlow.N0ReturnTrace.Q2.step75_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2
