/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState7
import ABCFlow.Leg3Data.Q0TangentState6
import ABCFlow.Leg3Trace.Q0Step6

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step6 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step6
  inputBox := box6
  outputBox := box7
  tubeBox := ![![⟨(-54810108687 : ℚ) / 144115188075855872, (-19736905707 : ℚ) / 72057594037927936⟩, ⟨(-423077381345 : ℚ) / 288230376151711744, (-803222013631 : ℚ) / 576460752303423488⟩, ⟨(958125646253 : ℚ) / 1152921504606846976, (1061597483153 : ℚ) / 1152921504606846976⟩], ![⟨(-351634646348597 : ℚ) / 1152921504606846976, (-41640738195337 : ℚ) / 144115188075855872⟩, ⟨(-17732882217083 : ℚ) / 144115188075855872, (-49045112125065 : ℚ) / 576460752303423488⟩, ⟨(-119915906194417 : ℚ) / 1152921504606846976, (-47685305716549 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step6_accepted : step6.check = true := by
  apply step6.check_of_parts ABCFlow.Leg3Trace.Q0.step6_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0
