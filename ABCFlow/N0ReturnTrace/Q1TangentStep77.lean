/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState78
import ABCFlow.N0ReturnData.Q1TangentState77
import ABCFlow.N0ReturnTrace.Q1Step77

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step77 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step77
  inputBox := box77
  outputBox := box78
  tubeBox := ![![⟨(158404145206281 : ℚ) / 1152921504606846976, (43634478204077 : ℚ) / 288230376151711744⟩, ⟨(-13332351294431 : ℚ) / 72057594037927936, (-52445607655313 : ℚ) / 288230376151711744⟩, ⟨(-83074600282723 : ℚ) / 576460752303423488, (-66124041285709 : ℚ) / 576460752303423488⟩], ![⟨(292708532155687 : ℚ) / 576460752303423488, (341807978974199 : ℚ) / 576460752303423488⟩, ⟨(-1054438226524733 : ℚ) / 1152921504606846976, (-496730626708719 : ℚ) / 576460752303423488⟩, ⟨(-169123489622939 : ℚ) / 576460752303423488, (-182264023160237 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step77_accepted : step77.check = true := by
  apply step77.check_of_parts ABCFlow.N0ReturnTrace.Q1.step77_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1
