/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState75
import ABCFlow.Leg8Data.Q3TangentState74
import ABCFlow.Leg8Trace.Q3Step74

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step74 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step74
  inputBox := box74
  outputBox := box75
  tubeBox := ![![⟨(111077029171425 : ℚ) / 576460752303423488, (125280946586069 : ℚ) / 576460752303423488⟩, ⟨(-32295904981601 : ℚ) / 144115188075855872, (-236287890913983 : ℚ) / 1152921504606846976⟩, ⟨(-66916987108773 : ℚ) / 1152921504606846976, (-23041920330311 : ℚ) / 1152921504606846976⟩], ![⟨(887598176296659 : ℚ) / 1152921504606846976, (1051843745137757 : ℚ) / 1152921504606846976⟩, ⟨(-1337813367872265 : ℚ) / 1152921504606846976, (-592484178832239 : ℚ) / 576460752303423488⟩, ⟨(135768111198411 : ℚ) / 1152921504606846976, (341237000259029 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step74_accepted : step74.check = true := by
  apply step74.check_of_parts ABCFlow.Leg8Trace.Q3.step74_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3
