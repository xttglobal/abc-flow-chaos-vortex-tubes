/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState21
import ABCFlow.Leg7Data.Q2TangentState20
import ABCFlow.Leg7Trace.Q2Step20

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step20 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step20
  inputBox := box20
  outputBox := box21
  tubeBox := ![![⟨(2499333885485 : ℚ) / 1152921504606846976, (1415463103169 : ℚ) / 576460752303423488⟩, ⟨(-379919723507 : ℚ) / 1152921504606846976, (-89261102673 : ℚ) / 288230376151711744⟩, ⟨(1314259437001 : ℚ) / 576460752303423488, (2885418428209 : ℚ) / 1152921504606846976⟩], ![⟨(-9104839953041 : ℚ) / 144115188075855872, (-61249284500987 : ℚ) / 1152921504606846976⟩, ⟨(-556112208676001 : ℚ) / 1152921504606846976, (-525663770930171 : ℚ) / 1152921504606846976⟩, ⟨(-526271497310591 : ℚ) / 1152921504606846976, (-62155095283571 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step20_accepted : step20.check = true := by
  apply step20.check_of_parts ABCFlow.Leg7Trace.Q2.step20_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2
