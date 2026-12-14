/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState126
import ABCFlow.N0ReturnData.Q0TangentState125
import ABCFlow.N0ReturnTrace.Q0Step125

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step125 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step125
  inputBox := box125
  outputBox := box126
  tubeBox := ![![⟨(7500209504829 : ℚ) / 18014398509481984, (35251702022109 : ℚ) / 72057594037927936⟩, ⟨(347185808677499 : ℚ) / 1152921504606846976, (429106452788561 : ℚ) / 1152921504606846976⟩, ⟨(-320548177002007 : ℚ) / 576460752303423488, (-558162525494801 : ℚ) / 1152921504606846976⟩], ![⟨(2086900633881105 : ℚ) / 1152921504606846976, (2482196298413573 : ℚ) / 1152921504606846976⟩, ⟨(1609394199299395 : ℚ) / 1152921504606846976, (995004972206395 : ℚ) / 576460752303423488⟩, ⟨(-1414543960805791 : ℚ) / 576460752303423488, (-302812417489107 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step125_accepted : step125.check = true := by
  apply step125.check_of_parts ABCFlow.N0ReturnTrace.Q0.step125_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0
