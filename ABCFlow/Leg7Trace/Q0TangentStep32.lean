/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState33
import ABCFlow.Leg7Data.Q0TangentState32
import ABCFlow.Leg7Trace.Q0Step32

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step32 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step32
  inputBox := box32
  outputBox := box33
  tubeBox := ![![⟨(1439861387753 : ℚ) / 144115188075855872, (13224427635347 : ℚ) / 1152921504606846976⟩, ⟨(-4852068747415 : ℚ) / 1152921504606846976, (-3892802464333 : ℚ) / 1152921504606846976⟩, ⟨(1098098672861 : ℚ) / 144115188075855872, (9858971925209 : ℚ) / 1152921504606846976⟩], ![⟨(1796612601811 : ℚ) / 72057594037927936, (4914619585053 : ℚ) / 144115188075855872⟩, ⟨(-844982338298993 : ℚ) / 1152921504606846976, (-414286117535969 : ℚ) / 576460752303423488⟩, ⟨(-380361163822943 : ℚ) / 576460752303423488, (-376414515590411 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step32_accepted : step32.check = true := by
  apply step32.check_of_parts ABCFlow.Leg7Trace.Q0.step32_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0
