/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState12
import ABCFlow.Leg4Data.Q0TangentState11
import ABCFlow.Leg4Trace.Q0Step11

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step11 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step11
  inputBox := box11
  outputBox := box12
  tubeBox := ![![⟨(311000066037 : ℚ) / 1152921504606846976, (478593012531 : ℚ) / 1152921504606846976⟩, ⟨(-1005870757529 : ℚ) / 1152921504606846976, (-864933207103 : ℚ) / 1152921504606846976⟩, ⟨(142989295015 : ℚ) / 144115188075855872, (1191283069835 : ℚ) / 1152921504606846976⟩], ![⟨(-235806396892969 : ℚ) / 1152921504606846976, (-209847589554695 : ℚ) / 1152921504606846976⟩, ⟨(-297453497719751 : ℚ) / 1152921504606846976, (-134248412741427 : ℚ) / 576460752303423488⟩, ⟨(-130468247068453 : ℚ) / 576460752303423488, (-232101051712205 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step11_accepted : step11.check = true := by
  apply step11.check_of_parts ABCFlow.Leg4Trace.Q0.step11_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0
