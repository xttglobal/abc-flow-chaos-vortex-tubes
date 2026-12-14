/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState5
import ABCFlow.N0ReturnData.Q3TangentState4
import ABCFlow.N0ReturnTrace.Q3Step4

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step4 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step4
  inputBox := box4
  outputBox := box5
  tubeBox := ![![⟨(-694191737997 : ℚ) / 1152921504606846976, (-614891333307 : ℚ) / 1152921504606846976⟩, ⟨(-126797284059 : ℚ) / 72057594037927936, (-996004130393 : ℚ) / 576460752303423488⟩, ⟨(3257063161 : ℚ) / 4503599627370496, (510106245007 : ℚ) / 576460752303423488⟩], ![⟨(-186789315784939 : ℚ) / 576460752303423488, (-364957386921257 : ℚ) / 1152921504606846976⟩, ⟨(-57418425902395 : ℚ) / 1152921504606846976, (-1147702885481 : ℚ) / 144115188075855872⟩, ⟨(-18497121974209 : ℚ) / 288230376151711744, (-27614867063721 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step4_accepted : step4.check = true := by
  apply step4.check_of_parts ABCFlow.N0ReturnTrace.Q3.step4_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3
