/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState80
import ABCFlow.N0ReturnData.Q1TangentState79
import ABCFlow.N0ReturnTrace.Q1Step79

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step79 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step79
  inputBox := box79
  outputBox := box80
  tubeBox := ![![⟨(67508603805967 : ℚ) / 576460752303423488, (148035610004635 : ℚ) / 1152921504606846976⟩, ⟨(-115950642071871 : ℚ) / 576460752303423488, (-109656938062949 : ℚ) / 576460752303423488⟩, ⟨(-57790164372707 : ℚ) / 288230376151711744, (-6178265963625 : ℚ) / 36028797018963968⟩], ![⟨(456460501783137 : ℚ) / 1152921504606846976, (531916385536669 : ℚ) / 1152921504606846976⟩, ⟨(-127878856227649 : ℚ) / 144115188075855872, (-999459781080203 : ℚ) / 1152921504606846976⟩, ⟨(-306296316399393 : ℚ) / 576460752303423488, (-29243866556577 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step79_accepted : step79.check = true := by
  apply step79.check_of_parts ABCFlow.N0ReturnTrace.Q1.step79_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1
