/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState25
import ABCFlow.Leg7Data.Q0TangentState24
import ABCFlow.Leg7Trace.Q0Step24

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step24 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step24
  inputBox := box24
  outputBox := box25
  tubeBox := ![![⟨(1023358563027 : ℚ) / 288230376151711744, (4634058789771 : ℚ) / 1152921504606846976⟩, ⟨(-722646693539 : ℚ) / 1152921504606846976, (-286676768331 : ℚ) / 576460752303423488⟩, ⟨(3843547480817 : ℚ) / 1152921504606846976, (4238203760465 : ℚ) / 1152921504606846976⟩], ![⟨(-35510530343377 : ℚ) / 1152921504606846976, (-13590111465493 : ℚ) / 576460752303423488⟩, ⟨(-674694741351055 : ℚ) / 1152921504606846976, (-80609232300329 : ℚ) / 144115188075855872⟩, ⟨(-636644632501755 : ℚ) / 1152921504606846976, (-38065667889163 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step24_accepted : step24.check = true := by
  apply step24.check_of_parts ABCFlow.Leg7Trace.Q0.step24_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0
