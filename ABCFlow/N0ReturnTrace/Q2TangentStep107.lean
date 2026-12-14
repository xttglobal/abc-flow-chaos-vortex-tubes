/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState108
import ABCFlow.N0ReturnData.Q2TangentState107
import ABCFlow.N0ReturnTrace.Q2Step107

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step107 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step107
  inputBox := box107
  outputBox := box108
  tubeBox := ![![⟨(-22049837835529 : ℚ) / 576460752303423488, (-18913495753889 : ℚ) / 1152921504606846976⟩, ⟨(-479438412774359 : ℚ) / 1152921504606846976, (-204951124890207 : ℚ) / 576460752303423488⟩, ⟨(-534710931603233 : ℚ) / 1152921504606846976, (-463784286179151 : ℚ) / 1152921504606846976⟩], ![⟨(-22678791652971 : ℚ) / 576460752303423488, (48169585665573 : ℚ) / 1152921504606846976⟩, ⟨(-1749695827816571 : ℚ) / 1152921504606846976, (-371588404884381 : ℚ) / 288230376151711744⟩, ⟨(-1891234163622197 : ℚ) / 1152921504606846976, (-1634163351108959 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step107_accepted : step107.check = true := by
  apply step107.check_of_parts ABCFlow.N0ReturnTrace.Q2.step107_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2
