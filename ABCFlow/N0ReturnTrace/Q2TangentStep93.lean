/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState94
import ABCFlow.N0ReturnData.Q2TangentState93
import ABCFlow.N0ReturnTrace.Q2Step93

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step93 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step93
  inputBox := box93
  outputBox := box94
  tubeBox := ![![⟨(-48806903773185 : ℚ) / 288230376151711744, (-39804231230787 : ℚ) / 288230376151711744⟩, ⟨(-544979060116087 : ℚ) / 576460752303423488, (-123921692848835 : ℚ) / 144115188075855872⟩, ⟨(-70160257561483 : ℚ) / 72057594037927936, (-1025570909075825 : ℚ) / 1152921504606846976⟩], ![⟨(-710633254067463 : ℚ) / 1152921504606846976, (-296141755097083 : ℚ) / 576460752303423488⟩, ⟨(-494476487311945 : ℚ) / 144115188075855872, (-3587395890852935 : ℚ) / 1152921504606846976⟩, ⟨(-3920619533021267 : ℚ) / 1152921504606846976, (-3548392657863743 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step93_accepted : step93.check = true := by
  apply step93.check_of_parts ABCFlow.N0ReturnTrace.Q2.step93_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2
