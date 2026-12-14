/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState49
import ABCFlow.Leg6Data.Q0TangentState48
import ABCFlow.Leg6Trace.Q0Step48

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step48 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step48
  inputBox := box48
  outputBox := box49
  tubeBox := ![![⟨(1247783432023 : ℚ) / 576460752303423488, (5171267015523 : ℚ) / 1152921504606846976⟩, ⟨(-7018049800047 : ℚ) / 288230376151711744, (-6530394917705 : ℚ) / 288230376151711744⟩, ⟨(18009295960523 : ℚ) / 1152921504606846976, (20363009085293 : ℚ) / 1152921504606846976⟩], ![⟨(122232835410175 : ℚ) / 1152921504606846976, (71634338889147 : ℚ) / 576460752303423488⟩, ⟨(-104230751953235 : ℚ) / 1152921504606846976, (-57614700821165 : ℚ) / 1152921504606846976⟩, ⟨(242563753386899 : ℚ) / 576460752303423488, (123275630808685 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step48_accepted : step48.check = true := by
  apply step48.check_of_parts ABCFlow.Leg6Trace.Q0.step48_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
