/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState88
import ABCFlow.N0ReturnData.Q0TangentState87
import ABCFlow.N0ReturnTrace.Q0Step87

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step87 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step87
  inputBox := box87
  outputBox := box88
  tubeBox := ![![⟨(492448209605 : ℚ) / 1152921504606846976, (26389816552253 : ℚ) / 1152921504606846976⟩, ⟨(-278112940300793 : ℚ) / 576460752303423488, (-487392156046291 : ℚ) / 1152921504606846976⟩, ⟨(-302683019603863 : ℚ) / 576460752303423488, (-538914106442191 : ℚ) / 1152921504606846976⟩], ![⟨(-4532664642689 : ℚ) / 72057594037927936, (2236005843185 : ℚ) / 144115188075855872⟩, ⟨(-2063108049956889 : ℚ) / 1152921504606846976, (-1816166313725185 : ℚ) / 1152921504606846976⟩, ⟨(-505870057594513 : ℚ) / 288230376151711744, (-884913090736273 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step87_accepted : step87.check = true := by
  apply step87.check_of_parts ABCFlow.N0ReturnTrace.Q0.step87_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0
