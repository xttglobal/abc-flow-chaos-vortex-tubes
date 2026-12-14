/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState70
import ABCFlow.N0ReturnData.Q0TangentState69
import ABCFlow.N0ReturnTrace.Q0Step69

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step69 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step69
  inputBox := box69
  outputBox := box70
  tubeBox := ![![⟨(44020036843703 : ℚ) / 144115188075855872, (101110281324443 : ℚ) / 288230376151711744⟩, ⟨(-24488230885255 : ℚ) / 72057594037927936, (-171047330508273 : ℚ) / 576460752303423488⟩, ⟨(148924626309425 : ℚ) / 1152921504606846976, (208682948761643 : ℚ) / 1152921504606846976⟩], ![⟨(869785962924657 : ℚ) / 576460752303423488, (2053688751509527 : ℚ) / 1152921504606846976⟩, ⟨(-1158674147327867 : ℚ) / 576460752303423488, (-15633856915351 : ℚ) / 9007199254740992⟩, ⟨(1196327787735459 : ℚ) / 1152921504606846976, (1512090519970763 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step69_accepted : step69.check = true := by
  apply step69.check_of_parts ABCFlow.N0ReturnTrace.Q0.step69_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0
