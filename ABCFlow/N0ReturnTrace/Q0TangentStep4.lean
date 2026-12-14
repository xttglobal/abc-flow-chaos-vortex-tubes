/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState5
import ABCFlow.N0ReturnData.Q0TangentState4
import ABCFlow.N0ReturnTrace.Q0Step4

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step4 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step4
  inputBox := box4
  outputBox := box5
  tubeBox := ![![⟨(-173531975739 : ℚ) / 288230376151711744, (-614848340353 : ℚ) / 1152921504606846976⟩, ⟨(-2028709189433 : ℚ) / 1152921504606846976, (-248996118029 : ℚ) / 144115188075855872⟩, ⟨(52122692867 : ℚ) / 72057594037927936, (510203073791 : ℚ) / 576460752303423488⟩], ![⟨(-373606291637189 : ℚ) / 1152921504606846976, (-364994113945373 : ℚ) / 1152921504606846976⟩, ⟨(-14357016145829 : ℚ) / 288230376151711744, (-9186199779545 : ℚ) / 1152921504606846976⟩, ⟨(-73879766454911 : ℚ) / 1152921504606846976, (-55139442292821 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step4_accepted : step4.check = true := by
  apply step4.check_of_parts ABCFlow.N0ReturnTrace.Q0.step4_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0
