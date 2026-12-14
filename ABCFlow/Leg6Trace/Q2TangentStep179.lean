/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState180
import ABCFlow.Leg6Data.Q2TangentState179
import ABCFlow.Leg6Trace.Q2Step179

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step179 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step179
  inputBox := box179
  outputBox := box180
  tubeBox := ![![⟨(-276332221121461 : ℚ) / 1152921504606846976, (-27766739445539 : ℚ) / 144115188075855872⟩, ⟨(554524413569 : ℚ) / 576460752303423488, (70697445950251 : ℚ) / 1152921504606846976⟩, ⟨(12560663249075 : ℚ) / 36028797018963968, (438339456347985 : ℚ) / 1152921504606846976⟩], ![⟨(770136618052241 : ℚ) / 1152921504606846976, (120995834643753 : ℚ) / 144115188075855872⟩, ⟨(-101458281239695 : ℚ) / 1152921504606846976, (135768337171927 : ℚ) / 1152921504606846976⟩, ⟨(-317792839556819 : ℚ) / 288230376151711744, (-136657994063757 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step179_accepted : step179.check = true := by
  apply step179.check_of_parts ABCFlow.Leg6Trace.Q2.step179_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
