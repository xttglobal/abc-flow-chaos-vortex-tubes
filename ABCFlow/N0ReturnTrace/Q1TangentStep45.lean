/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState46
import ABCFlow.N0ReturnData.Q1TangentState45
import ABCFlow.N0ReturnTrace.Q1Step45

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step45 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step45
  inputBox := box45
  outputBox := box46
  tubeBox := ![![⟨(20600148799353 : ℚ) / 288230376151711744, (96537403813349 : ℚ) / 1152921504606846976⟩, ⟨(-33028795766569 : ℚ) / 576460752303423488, (-13716085721459 : ℚ) / 288230376151711744⟩, ⟨(14311413710535 : ℚ) / 288230376151711744, (67597103782637 : ℚ) / 1152921504606846976⟩], ![⟨(423149788826283 : ℚ) / 1152921504606846976, (501658741430653 : ℚ) / 1152921504606846976⟩, ⟨(-927592256872181 : ℚ) / 1152921504606846976, (-886888695362169 : ℚ) / 1152921504606846976⟩, ⟨(-115697303604701 : ℚ) / 576460752303423488, (-142593215737171 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step45_accepted : step45.check = true := by
  apply step45.check_of_parts ABCFlow.N0ReturnTrace.Q1.step45_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1
