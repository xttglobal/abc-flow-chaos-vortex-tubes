/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState97
import ABCFlow.Leg2Data.Q0TangentState96
import ABCFlow.Leg2Trace.Q0Step96

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step96 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step96
  inputBox := box96
  outputBox := box97
  tubeBox := ![![⟨(-118923103956335 : ℚ) / 576460752303423488, (-109144533925049 : ℚ) / 576460752303423488⟩, ⟨(-569094537616491 : ℚ) / 576460752303423488, (-136653290084909 : ℚ) / 144115188075855872⟩, ⟨(-1183223873949883 : ℚ) / 1152921504606846976, (-1133009095081597 : ℚ) / 1152921504606846976⟩], ![⟨(-867186764485663 : ℚ) / 1152921504606846976, (-402025188160783 : ℚ) / 576460752303423488⟩, ⟨(-1094624931293487 : ℚ) / 288230376151711744, (-4186980495715677 : ℚ) / 1152921504606846976⟩, ⟨(-4419190447020939 : ℚ) / 1152921504606846976, (-2100082906426307 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step96_accepted : step96.check = true := by
  apply step96.check_of_parts ABCFlow.Leg2Trace.Q0.step96_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0
