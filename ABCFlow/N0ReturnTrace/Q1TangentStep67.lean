/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState68
import ABCFlow.N0ReturnData.Q1TangentState67
import ABCFlow.N0ReturnTrace.Q1Step67

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step67 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step67
  inputBox := box67
  outputBox := box68
  tubeBox := ![![⟨(225111942020185 : ℚ) / 576460752303423488, (126934868418373 : ℚ) / 288230376151711744⟩, ⟨(-61107245261275 : ℚ) / 144115188075855872, (-217563196315489 : ℚ) / 576460752303423488⟩, ⟨(131657856354787 : ℚ) / 576460752303423488, (162907563115401 : ℚ) / 576460752303423488⟩], ![⟨(1162849129347093 : ℚ) / 576460752303423488, (1336416414230075 : ℚ) / 576460752303423488⟩, ⟨(-733435264212185 : ℚ) / 288230376151711744, (-2592613139347999 : ℚ) / 1152921504606846976⟩, ⟨(1796663236565225 : ℚ) / 1152921504606846976, (532285704113183 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step67_accepted : step67.check = true := by
  apply step67.check_of_parts ABCFlow.N0ReturnTrace.Q1.step67_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1
