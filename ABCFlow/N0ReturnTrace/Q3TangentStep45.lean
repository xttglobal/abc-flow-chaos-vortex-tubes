/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState46
import ABCFlow.N0ReturnData.Q3TangentState45
import ABCFlow.N0ReturnTrace.Q3Step45

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step45 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step45
  inputBox := box45
  outputBox := box46
  tubeBox := ![![⟨(20579998579187 : ℚ) / 288230376151711744, (96442024543929 : ℚ) / 1152921504606846976⟩, ⟨(-65966032772427 : ℚ) / 1152921504606846976, (-13697017424897 : ℚ) / 288230376151711744⟩, ⟨(57178881007969 : ℚ) / 1152921504606846976, (16879272385569 : ℚ) / 288230376151711744⟩], ![⟨(424970491143059 : ℚ) / 1152921504606846976, (503782327438435 : ℚ) / 1152921504606846976⟩, ⟨(-465032354562223 : ℚ) / 576460752303423488, (-889174493237285 : ℚ) / 1152921504606846976⟩, ⟨(-231494043706519 : ℚ) / 1152921504606846976, (-71233356995675 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step45_accepted : step45.check = true := by
  apply step45.check_of_parts ABCFlow.N0ReturnTrace.Q3.step45_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3
