/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState5
import ABCFlow.Leg8Data.Q0TangentState4
import ABCFlow.Leg8Trace.Q0Step4

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step4 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step4
  inputBox := box4
  outputBox := box5
  tubeBox := ![![⟨(-739908222029 : ℚ) / 1152921504606846976, (-163868450709 : ℚ) / 288230376151711744⟩, ⟨(-539485589067 : ℚ) / 288230376151711744, (-529662443299 : ℚ) / 288230376151711744⟩, ⟨(886040076987 : ℚ) / 1152921504606846976, (271024119581 : ℚ) / 288230376151711744⟩], ![⟨(-373377896359879 : ℚ) / 1152921504606846976, (-91185757254987 : ℚ) / 288230376151711744⟩, ⟨(-14261221994605 : ℚ) / 288230376151711744, (-4414772204003 : ℚ) / 576460752303423488⟩, ⟨(-74483520820783 : ℚ) / 1152921504606846976, (-6955481364621 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step4_accepted : step4.check = true := by
  apply step4.check_of_parts ABCFlow.Leg8Trace.Q0.step4_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0
