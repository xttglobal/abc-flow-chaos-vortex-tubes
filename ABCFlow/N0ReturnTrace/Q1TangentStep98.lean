/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState99
import ABCFlow.N0ReturnData.Q1TangentState98
import ABCFlow.N0ReturnTrace.Q1Step98

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step98 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step98
  inputBox := box98
  outputBox := box99
  tubeBox := ![![⟨(-251901643849655 : ℚ) / 1152921504606846976, (-120649903942799 : ℚ) / 576460752303423488⟩, ⟨(-1186352037786289 : ℚ) / 1152921504606846976, (-1127751266755573 : ℚ) / 1152921504606846976⟩, ⟨(-620929637817603 : ℚ) / 576460752303423488, (-148662913419395 : ℚ) / 144115188075855872⟩], ![⟨(-844457337469539 : ℚ) / 1152921504606846976, (-393152445246449 : ℚ) / 576460752303423488⟩, ⟨(-4274383755405183 : ℚ) / 1152921504606846976, (-4042239822721423 : ℚ) / 1152921504606846976⟩, ⟨(-4346513689955007 : ℚ) / 1152921504606846976, (-2070126967184935 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step98_accepted : step98.check = true := by
  apply step98.check_of_parts ABCFlow.N0ReturnTrace.Q1.step98_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1
