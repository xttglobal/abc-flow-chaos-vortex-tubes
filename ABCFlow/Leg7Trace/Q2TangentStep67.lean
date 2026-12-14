/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState68
import ABCFlow.Leg7Data.Q2TangentState67
import ABCFlow.Leg7Trace.Q2Step67

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step67 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step67
  inputBox := box67
  outputBox := box68
  tubeBox := ![![⟨(145545571386351 : ℚ) / 288230376151711744, (40524610397879 : ℚ) / 72057594037927936⟩, ⟨(-311291150926803 : ℚ) / 576460752303423488, (-280533023105693 : ℚ) / 576460752303423488⟩, ⟨(94174964381385 : ℚ) / 288230376151711744, (223643242544811 : ℚ) / 576460752303423488⟩], ![⟨(2994169419688485 : ℚ) / 1152921504606846976, (3386606111025763 : ℚ) / 1152921504606846976⟩, ⟨(-458406949741889 : ℚ) / 144115188075855872, (-1642230164259631 : ℚ) / 576460752303423488⟩, ⟨(1193845118892435 : ℚ) / 576460752303423488, (1377119523660767 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step67_accepted : step67.check = true := by
  apply step67.check_of_parts ABCFlow.Leg7Trace.Q2.step67_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2
