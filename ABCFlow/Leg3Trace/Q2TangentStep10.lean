/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState11
import ABCFlow.Leg3Data.Q2TangentState10
import ABCFlow.Leg3Trace.Q2Step10

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step10 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step10
  inputBox := box10
  outputBox := box11
  tubeBox := ![![⟨(39269560015 : ℚ) / 288230376151711744, (166754936283 : ℚ) / 576460752303423488⟩, ⟨(-1213128487171 : ℚ) / 1152921504606846976, (-1062348045849 : ℚ) / 1152921504606846976⟩, ⟨(73671302933 : ℚ) / 72057594037927936, (609817094555 : ℚ) / 576460752303423488⟩], ![⟨(-130453395947307 : ℚ) / 576460752303423488, (-234682739113827 : ℚ) / 1152921504606846976⟩, ⟨(-270818291572447 : ℚ) / 1152921504606846976, (-120008623736947 : ℚ) / 576460752303423488⟩, ⟨(-115757436494493 : ℚ) / 576460752303423488, (-101330372164395 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step10_accepted : step10.check = true := by
  apply step10.check_of_parts ABCFlow.Leg3Trace.Q2.step10_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2
