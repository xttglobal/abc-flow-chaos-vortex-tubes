/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState68
import ABCFlow.Leg7Data.Q1TangentState67
import ABCFlow.Leg7Trace.Q1Step67

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step67 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step67
  inputBox := box67
  outputBox := box68
  tubeBox := ![![⟨(18155773194475 : ℚ) / 36028797018963968, (161783845007183 : ℚ) / 288230376151711744⟩, ⟨(-621397371905163 : ℚ) / 1152921504606846976, (-34995285566397 : ℚ) / 72057594037927936⟩, ⟨(375645487926241 : ℚ) / 1152921504606846976, (111546000090877 : ℚ) / 288230376151711744⟩], ![⟨(2978480095766245 : ℚ) / 1152921504606846976, (3369507282216935 : ℚ) / 1152921504606846976⟩, ⟨(-912623090614823 : ℚ) / 288230376151711744, (-3268936643468905 : ℚ) / 1152921504606846976⟩, ⟨(2376054330874183 : ℚ) / 1152921504606846976, (2677020146215 : ℚ) / 1125899906842624⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step67_accepted : step67.check = true := by
  apply step67.check_of_parts ABCFlow.Leg7Trace.Q1.step67_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1
