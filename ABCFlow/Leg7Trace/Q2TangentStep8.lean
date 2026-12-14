/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState9
import ABCFlow.Leg7Data.Q2TangentState8
import ABCFlow.Leg7Trace.Q2Step8

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step8 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step8
  inputBox := box8
  outputBox := box9
  tubeBox := ![![⟨(-108033789527 : ℚ) / 576460752303423488, (-3034068635 : ℚ) / 144115188075855872⟩, ⟨(-55260174155 : ℚ) / 36028797018963968, (-1608275053021 : ℚ) / 1152921504606846976⟩, ⟨(1266168801693 : ℚ) / 1152921504606846976, (1326663209911 : ℚ) / 1152921504606846976⟩], ![⟨(-154259993961903 : ℚ) / 576460752303423488, (-283541587903379 : ℚ) / 1152921504606846976⟩, ⟨(-207868926515143 : ℚ) / 1152921504606846976, (-85491848941015 : ℚ) / 576460752303423488⟩, ⟨(-182906807895107 : ℚ) / 1152921504606846976, (-154481448090249 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step8_accepted : step8.check = true := by
  apply step8.check_of_parts ABCFlow.Leg7Trace.Q2.step8_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2
