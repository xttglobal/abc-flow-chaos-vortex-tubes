/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState24
import ABCFlow.Leg8Data.Q0TangentState23
import ABCFlow.Leg8Trace.Q0Step23

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step23 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step23
  inputBox := box23
  outputBox := box24
  tubeBox := ![![⟨(3866405704593 : ℚ) / 1152921504606846976, (4380889836121 : ℚ) / 1152921504606846976⟩, ⟨(-603585624301 : ℚ) / 1152921504606846976, (-480951564823 : ℚ) / 1152921504606846976⟩, ⟨(3750806334273 : ℚ) / 1152921504606846976, (1033243894275 : ℚ) / 288230376151711744⟩], ![⟨(-5478509038451 : ℚ) / 144115188075855872, (-17405910971501 : ℚ) / 576460752303423488⟩, ⟨(-311857216326747 : ℚ) / 576460752303423488, (-596426031220115 : ℚ) / 1152921504606846976⟩, ⟨(-583899417802833 : ℚ) / 1152921504606846976, (-558270002011477 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step23_accepted : step23.check = true := by
  apply step23.check_of_parts ABCFlow.Leg8Trace.Q0.step23_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0
