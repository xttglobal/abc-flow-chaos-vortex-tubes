/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState100
import ABCFlow.Leg2Data.Q0TangentState99
import ABCFlow.Leg2Trace.Q0Step99

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step99 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step99
  inputBox := box99
  outputBox := box100
  tubeBox := ![![⟨(-113225027202153 : ℚ) / 576460752303423488, (-208799226485363 : ℚ) / 1152921504606846976⟩, ⟨(-528891538010387 : ℚ) / 576460752303423488, (-981471830708419 : ℚ) / 1152921504606846976⟩, ⟨(-1114852860635399 : ℚ) / 1152921504606846976, (-1042216792220567 : ℚ) / 1152921504606846976⟩], ![⟨(-794601360573787 : ℚ) / 1152921504606846976, (-709281815947813 : ℚ) / 1152921504606846976⟩, ⟨(-2035649238910363 : ℚ) / 576460752303423488, (-1879635336380571 : ℚ) / 576460752303423488⟩, ⟨(-2084280528073457 : ℚ) / 576460752303423488, (-484352406216139 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step99_accepted : step99.check = true := by
  apply step99.check_of_parts ABCFlow.Leg2Trace.Q0.step99_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0
