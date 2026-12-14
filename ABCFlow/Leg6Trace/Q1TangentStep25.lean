/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState26
import ABCFlow.Leg6Data.Q1TangentState25
import ABCFlow.Leg6Trace.Q1Step25

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step25 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step25
  inputBox := box25
  outputBox := box26
  tubeBox := ![![⟨(-10248325323203 : ℚ) / 1152921504606846976, (-3885602701591 : ℚ) / 576460752303423488⟩, ⟨(-9279000386685 : ℚ) / 288230376151711744, (-4360718108985 : ℚ) / 144115188075855872⟩, ⟨(-14985606260039 : ℚ) / 1152921504606846976, (-6388931062075 : ℚ) / 576460752303423488⟩], ![⟨(-151453021665895 : ℚ) / 576460752303423488, (-8896980228807 : ℚ) / 36028797018963968⟩, ⟨(400044411338465 : ℚ) / 576460752303423488, (447904134960385 : ℚ) / 576460752303423488⟩, ⟨(125797903128543 : ℚ) / 144115188075855872, (277683289025879 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step25_accepted : step25.check = true := by
  apply step25.check_of_parts ABCFlow.Leg6Trace.Q1.step25_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
