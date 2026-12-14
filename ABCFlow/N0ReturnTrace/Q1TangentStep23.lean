/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState24
import ABCFlow.N0ReturnData.Q1TangentState23
import ABCFlow.N0ReturnTrace.Q1Step23

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step23 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step23
  inputBox := box23
  outputBox := box24
  tubeBox := ![![⟨(1821499427393 : ℚ) / 576460752303423488, (1032104231005 : ℚ) / 288230376151711744⟩, ⟨(-284027724851 : ℚ) / 576460752303423488, (-451512666027 : ℚ) / 1152921504606846976⟩, ⟨(884016615117 : ℚ) / 288230376151711744, (3896452909465 : ℚ) / 1152921504606846976⟩], ![⟨(-43790015797997 : ℚ) / 1152921504606846976, (-17378482652753 : ℚ) / 576460752303423488⟩, ⟨(-77703283870767 : ℚ) / 144115188075855872, (-297307151072459 : ℚ) / 576460752303423488⟩, ⟨(-290679068466999 : ℚ) / 576460752303423488, (-277991770341437 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step23_accepted : step23.check = true := by
  apply step23.check_of_parts ABCFlow.N0ReturnTrace.Q1.step23_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1
