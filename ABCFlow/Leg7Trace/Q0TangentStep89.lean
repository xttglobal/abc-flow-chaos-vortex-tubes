/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState90
import ABCFlow.Leg7Data.Q0TangentState89
import ABCFlow.Leg7Trace.Q0Step89

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step89 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step89
  inputBox := box89
  outputBox := box90
  tubeBox := ![![⟨(-7180120382291 : ℚ) / 288230376151711744, (4078727566395 : ℚ) / 1152921504606846976⟩, ⟨(-356066651597877 : ℚ) / 576460752303423488, (-624065004349643 : ℚ) / 1152921504606846976⟩, ⟨(-47722922429779 : ℚ) / 72057594037927936, (-10618106666807 : ℚ) / 18014398509481984⟩], ![⟨(-90642925183413 : ℚ) / 576460752303423488, (-71032042846475 : ℚ) / 1152921504606846976⟩, ⟨(-2581437537132783 : ℚ) / 1152921504606846976, (-1132983334115077 : ℚ) / 576460752303423488⟩, ⟨(-316664519411705 : ℚ) / 144115188075855872, (-277095393855731 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step89_accepted : step89.check = true := by
  apply step89.check_of_parts ABCFlow.Leg7Trace.Q0.step89_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0
