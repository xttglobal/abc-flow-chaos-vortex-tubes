/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState88
import ABCFlow.Leg6Data.Q1TangentState87
import ABCFlow.Leg6Trace.Q1Step87

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step87 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step87
  inputBox := box87
  outputBox := box88
  tubeBox := ![![⟨(-14724094466193 : ℚ) / 1152921504606846976, (-7248298778357 : ℚ) / 576460752303423488⟩, ⟨(-60401162267141 : ℚ) / 1152921504606846976, (-3746731714703 : ℚ) / 72057594037927936⟩, ⟨(-7746386095327 : ℚ) / 144115188075855872, (-14578756067137 : ℚ) / 288230376151711744⟩], ![⟨(-19866063400267 : ℚ) / 1152921504606846976, (-6067998510139 : ℚ) / 1152921504606846976⟩, ⟨(-59923945607525 : ℚ) / 72057594037927936, (-935254481595209 : ℚ) / 1152921504606846976⟩, ⟨(-849357172771829 : ℚ) / 1152921504606846976, (-404329114756349 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step87_accepted : step87.check = true := by
  apply step87.check_of_parts ABCFlow.Leg6Trace.Q1.step87_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
