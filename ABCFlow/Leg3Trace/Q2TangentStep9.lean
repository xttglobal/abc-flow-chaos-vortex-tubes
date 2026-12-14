/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState10
import ABCFlow.Leg3Data.Q2TangentState9
import ABCFlow.Leg3Trace.Q2Step9

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step9 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step9
  inputBox := box9
  outputBox := box10
  tubeBox := ![![⟨(-3326489659 : ℚ) / 288230376151711744, (158728026913 : ℚ) / 1152921504606846976⟩, ⟨(-679769597495 : ℚ) / 576460752303423488, (-605055011155 : ℚ) / 576460752303423488⟩, ⟨(142497616225 : ℚ) / 144115188075855872, (147622724029 : ℚ) / 144115188075855872⟩], ![⟨(-143371151587375 : ℚ) / 576460752303423488, (-16278493407201 : ℚ) / 72057594037927936⟩, ⟨(-15146013936741 : ℚ) / 72057594037927936, (-104433903186505 : ℚ) / 576460752303423488⟩, ⟨(-202894558354753 : ℚ) / 1152921504606846976, (-174094871538521 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step9_accepted : step9.check = true := by
  apply step9.check_of_parts ABCFlow.Leg3Trace.Q2.step9_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2
