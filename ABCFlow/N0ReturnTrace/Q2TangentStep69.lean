/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState70
import ABCFlow.N0ReturnData.Q2TangentState69
import ABCFlow.N0ReturnTrace.Q2Step69

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step69 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step69
  inputBox := box69
  outputBox := box70
  tubeBox := ![![⟨(353564725089883 : ℚ) / 1152921504606846976, (12688653757451 : ℚ) / 36028797018963968⟩, ⟨(-393346321251559 : ℚ) / 1152921504606846976, (-343447850420211 : ℚ) / 1152921504606846976⟩, ⟨(18768780166831 : ℚ) / 144115188075855872, (52520497814289 : ℚ) / 288230376151711744⟩], ![⟨(1757109540033323 : ℚ) / 1152921504606846976, (2073813602896259 : ℚ) / 1152921504606846976⟩, ⟨(-2337546280349115 : ℚ) / 1152921504606846976, (-1009430117519699 : ℚ) / 576460752303423488⟩, ⟨(1207431229059075 : ℚ) / 1152921504606846976, (47681194201591 : ℚ) / 36028797018963968⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step69_accepted : step69.check = true := by
  apply step69.check_of_parts ABCFlow.N0ReturnTrace.Q2.step69_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2
