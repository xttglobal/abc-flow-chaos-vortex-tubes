/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState5
import ABCFlow.N0ReturnData.Q2TangentState4
import ABCFlow.N0ReturnTrace.Q2Step4

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step4 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step4
  inputBox := box4
  outputBox := box5
  tubeBox := ![![⟨(-347085229545 : ℚ) / 576460752303423488, (-153719250133 : ℚ) / 288230376151711744⟩, ⟨(-126796298065 : ℚ) / 72057594037927936, (-1991995163113 : ℚ) / 1152921504606846976⟩, ⟨(833859813233 : ℚ) / 1152921504606846976, (510138524161 : ℚ) / 576460752303423488⟩], ![⟨(-186793925606909 : ℚ) / 576460752303423488, (-364969628602079 : ℚ) / 1152921504606846976⟩, ⟨(-57421644911949 : ℚ) / 1152921504606846976, (-9183153541343 : ℚ) / 1152921504606846976⟩, ⟨(-73952248363905 : ℚ) / 1152921504606846976, (-431247165721 : ℚ) / 9007199254740992⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step4_accepted : step4.check = true := by
  apply step4.check_of_parts ABCFlow.N0ReturnTrace.Q2.step4_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2
