/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState116
import ABCFlow.Leg7Data.Q1TangentState115
import ABCFlow.Leg7Trace.Q1Step115

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step115 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step115
  inputBox := box115
  outputBox := box116
  tubeBox := ![![⟨(23070402637577 : ℚ) / 288230376151711744, (115030609575413 : ℚ) / 1152921504606846976⟩, ⟨(-47660603683285 : ℚ) / 288230376151711744, (-72891888609271 : ℚ) / 576460752303423488⟩, ⟨(-327353480970119 : ℚ) / 1152921504606846976, (-153184327367759 : ℚ) / 576460752303423488⟩], ![⟨(453044542618791 : ℚ) / 1152921504606846976, (34263931527661 : ℚ) / 72057594037927936⟩, ⟨(-648116514843619 : ℚ) / 1152921504606846976, (-116032192165437 : ℚ) / 288230376151711744⟩, ⟨(-1206126664572849 : ℚ) / 1152921504606846976, (-567516594185581 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step115_accepted : step115.check = true := by
  apply step115.check_of_parts ABCFlow.Leg7Trace.Q1.step115_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1
