/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState17
import ABCFlow.Leg7Data.Q2TangentState16
import ABCFlow.Leg7Trace.Q2Step16

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step16 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step16
  inputBox := box16
  outputBox := box17
  tubeBox := ![![⟨(180540964165 : ℚ) / 144115188075855872, (1678879199935 : ℚ) / 1152921504606846976⟩, ⟨(-595514249101 : ℚ) / 1152921504606846976, (-489964412143 : ℚ) / 1152921504606846976⟩, ⟨(1862371549199 : ℚ) / 1152921504606846976, (2017943942647 : ℚ) / 1152921504606846976⟩], ![⟨(-127531643683175 : ℚ) / 1152921504606846976, (-54962705210467 : ℚ) / 576460752303423488⟩, ⟨(-436631429167891 : ℚ) / 1152921504606846976, (-203867620873883 : ℚ) / 576460752303423488⟩, ⟨(-102780815546535 : ℚ) / 288230376151711744, (-382572394941239 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step16_accepted : step16.check = true := by
  apply step16.check_of_parts ABCFlow.Leg7Trace.Q2.step16_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2
