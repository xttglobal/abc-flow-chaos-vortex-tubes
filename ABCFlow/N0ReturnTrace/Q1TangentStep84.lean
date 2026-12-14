/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState85
import ABCFlow.N0ReturnData.Q1TangentState84
import ABCFlow.N0ReturnTrace.Q1Step84

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step84 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step84
  inputBox := box84
  outputBox := box85
  tubeBox := ![![⟨(67113757228649 : ℚ) / 1152921504606846976, (21131260466373 : ℚ) / 288230376151711744⟩, ⟨(-378823824096499 : ℚ) / 1152921504606846976, (-335651414265755 : ℚ) / 1152921504606846976⟩, ⟨(-214609933454557 : ℚ) / 576460752303423488, (-381886505506699 : ℚ) / 1152921504606846976⟩], ![⟨(163556498729329 : ℚ) / 1152921504606846976, (116439689798187 : ℚ) / 576460752303423488⟩, ⟨(-1465129127365011 : ℚ) / 1152921504606846976, (-657722555739355 : ℚ) / 576460752303423488⟩, ⟨(-1382027725298125 : ℚ) / 1152921504606846976, (-1196136318082347 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step84_accepted : step84.check = true := by
  apply step84.check_of_parts ABCFlow.N0ReturnTrace.Q1.step84_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1
