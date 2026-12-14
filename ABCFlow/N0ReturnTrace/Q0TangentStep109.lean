/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState110
import ABCFlow.N0ReturnData.Q0TangentState109
import ABCFlow.N0ReturnTrace.Q0Step109

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step109 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step109
  inputBox := box109
  outputBox := box110
  tubeBox := ![![⟨(-383946679571 : ℚ) / 288230376151711744, (19586801001515 : ℚ) / 1152921504606846976⟩, ⟨(-182681279432983 : ℚ) / 576460752303423488, (-310111825401627 : ℚ) / 1152921504606846976⟩, ⟨(-26539708365797 : ℚ) / 72057594037927936, (-23269057191587 : ℚ) / 72057594037927936⟩], ![⟨(26746334421431 : ℚ) / 288230376151711744, (184024424395755 : ℚ) / 1152921504606846976⟩, ⟨(-329912520256125 : ℚ) / 288230376151711744, (-1108491845879325 : ℚ) / 1152921504606846976⟩, ⟨(-23484214247121 : ℚ) / 18014398509481984, (-1316670243864497 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step109_accepted : step109.check = true := by
  apply step109.check_of_parts ABCFlow.N0ReturnTrace.Q0.step109_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0
