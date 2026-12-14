/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState96
import ABCFlow.Leg8Data.Q3TangentState95
import ABCFlow.Leg8Trace.Q3Step95

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step95 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step95
  inputBox := box95
  outputBox := box96
  tubeBox := ![![⟨(-260617574453499 : ℚ) / 1152921504606846976, (-28671947839033 : ℚ) / 144115188075855872⟩, ⟨(-162115774968323 : ℚ) / 144115188075855872, (-303624078311921 : ℚ) / 288230376151711744⟩, ⟨(-1340500421211751 : ℚ) / 1152921504606846976, (-1254785441077983 : ℚ) / 1152921504606846976⟩], ![⟨(-861953401185691 : ℚ) / 1152921504606846976, (-23985141214091 : ℚ) / 36028797018963968⟩, ⟨(-2217867658006067 : ℚ) / 576460752303423488, (-4137062274495487 : ℚ) / 1152921504606846976⟩, ⟨(-277691619529391 : ℚ) / 72057594037927936, (-2062473768058405 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step95_accepted : step95.check = true := by
  apply step95.check_of_parts ABCFlow.Leg8Trace.Q3.step95_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3
