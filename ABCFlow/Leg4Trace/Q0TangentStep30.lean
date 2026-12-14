/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState31
import ABCFlow.Leg4Data.Q0TangentState30
import ABCFlow.Leg4Trace.Q0Step30

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step30 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step30
  inputBox := box30
  outputBox := box31
  tubeBox := ![![⟨(7330175356673 : ℚ) / 1152921504606846976, (525088567859 : ℚ) / 72057594037927936⟩, ⟨(-2719917825093 : ℚ) / 1152921504606846976, (-2150873402471 : ℚ) / 1152921504606846976⟩, ⟨(2928725436707 : ℚ) / 576460752303423488, (3272659679165 : ℚ) / 576460752303423488⟩], ![⟨(4554768483325 : ℚ) / 1152921504606846976, (6261876955351 : ℚ) / 576460752303423488⟩, ⟨(-757226584917547 : ℚ) / 1152921504606846976, (-370653951056273 : ℚ) / 576460752303423488⟩, ⟨(-174113814563411 : ℚ) / 288230376151711744, (-685418247175473 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step30_accepted : step30.check = true := by
  apply step30.check_of_parts ABCFlow.Leg4Trace.Q0.step30_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0
