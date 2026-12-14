/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState37
import ABCFlow.Leg2Data.Q0TangentState36
import ABCFlow.Leg2Trace.Q0Step36

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step36 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step36
  inputBox := box36
  outputBox := box37
  tubeBox := ![![⟨(9725482630213 : ℚ) / 576460752303423488, (11270130388331 : ℚ) / 576460752303423488⟩, ⟨(-2778970108523 : ℚ) / 288230376151711744, (-9082450383713 : ℚ) / 1152921504606846976⟩, ⟨(13735808431943 : ℚ) / 1152921504606846976, (15726565015043 : ℚ) / 1152921504606846976⟩], ![⟨(85114439796149 : ℚ) / 1152921504606846976, (52005605640213 : ℚ) / 576460752303423488⟩, ⟨(-49984305989505 : ℚ) / 72057594037927936, (-795370575999749 : ℚ) / 1152921504606846976⟩, ⟨(-654186206810827 : ℚ) / 1152921504606846976, (-632194891939145 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step36_accepted : step36.check = true := by
  apply step36.check_of_parts ABCFlow.Leg2Trace.Q0.step36_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0
