/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState37
import ABCFlow.Leg2Data.Q1TangentState36
import ABCFlow.Leg2Trace.Q1Step36

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step36 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step36
  inputBox := box36
  outputBox := box37
  tubeBox := ![![⟨(9721667791081 : ℚ) / 576460752303423488, (2816388832929 : ℚ) / 144115188075855872⟩, ⟨(-11108083690923 : ℚ) / 1152921504606846976, (-4538024131605 : ℚ) / 576460752303423488⟩, ⟨(6865218964915 : ℚ) / 576460752303423488, (7859997989107 : ℚ) / 576460752303423488⟩], ![⟨(85359444257509 : ℚ) / 1152921504606846976, (26073090715363 : ℚ) / 288230376151711744⟩, ⟨(-200115112572457 : ℚ) / 288230376151711744, (-796039558581631 : ℚ) / 1152921504606846976⟩, ⟨(-654605596931909 : ℚ) / 1152921504606846976, (-316306573683043 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step36_accepted : step36.check = true := by
  apply step36.check_of_parts ABCFlow.Leg2Trace.Q1.step36_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1
