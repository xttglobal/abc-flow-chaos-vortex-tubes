/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState23
import ABCFlow.N0ReturnData.Q3TangentState22
import ABCFlow.N0ReturnTrace.Q3Step22

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step22 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step22
  inputBox := box22
  outputBox := box23
  tubeBox := ![![⟨(3215666023231 : ℚ) / 1152921504606846976, (1821221086823 : ℚ) / 576460752303423488⟩, ⟨(-451450971117 : ℚ) / 1152921504606846976, (-376241695701 : ℚ) / 1152921504606846976⟩, ⟨(802968775417 : ℚ) / 288230376151711744, (3535478495485 : ℚ) / 1152921504606846976⟩], ![⟨(-13186153767683 : ℚ) / 288230376151711744, (-42987331684847 : ℚ) / 1152921504606846976⟩, ⟨(-595851967528565 : ℚ) / 1152921504606846976, (-142080986058893 : ℚ) / 288230376151711744⟩, ⟨(-557508410671023 : ℚ) / 1152921504606846976, (-265659995390583 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step22_accepted : step22.check = true := by
  apply step22.check_of_parts ABCFlow.N0ReturnTrace.Q3.step22_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3
