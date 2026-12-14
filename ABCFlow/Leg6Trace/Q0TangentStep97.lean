/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState98
import ABCFlow.Leg6Data.Q0TangentState97
import ABCFlow.Leg6Trace.Q0Step97

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step97 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step97
  inputBox := box97
  outputBox := box98
  tubeBox := ![![⟨(-37952288555875 : ℚ) / 1152921504606846976, (-16517227143701 : ℚ) / 576460752303423488⟩, ⟨(-24367896196201 : ℚ) / 576460752303423488, (-44392265648119 : ℚ) / 1152921504606846976⟩, ⟨(-5391423606389 : ℚ) / 72057594037927936, (-41928184206153 : ℚ) / 576460752303423488⟩], ![⟨(113275842422009 : ℚ) / 1152921504606846976, (67944399785493 : ℚ) / 576460752303423488⟩, ⟨(-269621216272801 : ℚ) / 288230376151711744, (-536118048314979 : ℚ) / 576460752303423488⟩, ⟨(-912992609783251 : ℚ) / 1152921504606846976, (-442867706509685 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step97_accepted : step97.check = true := by
  apply step97.check_of_parts ABCFlow.Leg6Trace.Q0.step97_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
