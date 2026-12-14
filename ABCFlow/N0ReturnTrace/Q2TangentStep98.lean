/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState99
import ABCFlow.N0ReturnData.Q2TangentState98
import ABCFlow.N0ReturnTrace.Q2Step98

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step98 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step98
  inputBox := box98
  outputBox := box99
  tubeBox := ![![⟨(-252159692151033 : ℚ) / 1152921504606846976, (-241627594691199 : ℚ) / 1152921504606846976⟩, ⟨(-37118446661977 : ℚ) / 36028797018963968, (-1129369095455375 : ℚ) / 1152921504606846976⟩, ⟨(-621641496010285 : ℚ) / 576460752303423488, (-595463480744581 : ℚ) / 576460752303423488⟩], ![⟨(-849088935821667 : ℚ) / 1152921504606846976, (-790985054290757 : ℚ) / 1152921504606846976⟩, ⟨(-2148296486890681 : ℚ) / 576460752303423488, (-4064181746221851 : ℚ) / 1152921504606846976⟩, ⟨(-2184642861056197 : ℚ) / 576460752303423488, (-4162919929419565 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step98_accepted : step98.check = true := by
  apply step98.check_of_parts ABCFlow.N0ReturnTrace.Q2.step98_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2
