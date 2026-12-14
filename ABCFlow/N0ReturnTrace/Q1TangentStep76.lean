/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState77
import ABCFlow.N0ReturnData.Q1TangentState76
import ABCFlow.N0ReturnTrace.Q1Step76

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step76 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step76
  inputBox := box76
  outputBox := box77
  tubeBox := ![![⟨(21451161719589 : ℚ) / 144115188075855872, (190274616650311 : ℚ) / 1152921504606846976⟩, ⟨(-216308466546905 : ℚ) / 1152921504606846976, (-103809448230995 : ℚ) / 576460752303423488⟩, ⟨(-133905822796947 : ℚ) / 1152921504606846976, (-98524486250191 : ℚ) / 1152921504606846976⟩], ![⟨(662578162099933 : ℚ) / 1152921504606846976, (777067034002003 : ℚ) / 1152921504606846976⟩, ⟨(-1109271198576573 : ℚ) / 1152921504606846976, (-1022051117122591 : ℚ) / 1152921504606846976⟩, ⟨(-195325072235489 : ℚ) / 1152921504606846976, (-14448731323803 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step76_accepted : step76.check = true := by
  apply step76.check_of_parts ABCFlow.N0ReturnTrace.Q1.step76_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1
