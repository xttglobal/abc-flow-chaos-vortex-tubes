/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState15
import ABCFlow.Leg6Data.Q1TangentState14
import ABCFlow.Leg6Trace.Q1Step14

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step14 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step14
  inputBox := box14
  outputBox := box15
  tubeBox := ![![⟨(-17594432920053 : ℚ) / 1152921504606846976, (-8564186349571 : ℚ) / 576460752303423488⟩, ⟨(-18149735476743 : ℚ) / 1152921504606846976, (-16946203230379 : ℚ) / 1152921504606846976⟩, ⟨(285364922771 : ℚ) / 1152921504606846976, (340247172519 : ℚ) / 576460752303423488⟩], ![⟨(-50053942650699 : ℚ) / 576460752303423488, (-43347826517069 : ℚ) / 576460752303423488⟩, ⟨(199036962063797 : ℚ) / 1152921504606846976, (27727683226141 : ℚ) / 144115188075855872⟩, ⟨(257626266815119 : ℚ) / 1152921504606846976, (293078623442823 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step14_accepted : step14.check = true := by
  apply step14.check_of_parts ABCFlow.Leg6Trace.Q1.step14_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
