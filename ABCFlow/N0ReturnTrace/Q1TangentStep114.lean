/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState115
import ABCFlow.N0ReturnData.Q1TangentState114
import ABCFlow.N0ReturnTrace.Q1Step114

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step114 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step114
  inputBox := box114
  outputBox := box115
  tubeBox := ![![⟨(83868870365787 : ℚ) / 1152921504606846976, (25946899730375 : ℚ) / 288230376151711744⟩, ⟨(-162261442605439 : ℚ) / 1152921504606846976, (-123456889934347 : ℚ) / 1152921504606846976⟩, ⟨(-72006280683525 : ℚ) / 288230376151711744, (-271035110329281 : ℚ) / 1152921504606846976⟩], ![⟨(415704544783291 : ℚ) / 1152921504606846976, (499777100068769 : ℚ) / 1152921504606846976⟩, ⟨(-275675570703469 : ℚ) / 576460752303423488, (-390610800058571 : ℚ) / 1152921504606846976⟩, ⟨(-67769865662367 : ℚ) / 72057594037927936, (-1028930712945429 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step114_accepted : step114.check = true := by
  apply step114.check_of_parts ABCFlow.N0ReturnTrace.Q1.step114_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1
