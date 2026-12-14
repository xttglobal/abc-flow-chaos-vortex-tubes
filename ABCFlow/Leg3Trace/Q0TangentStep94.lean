/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState95
import ABCFlow.Leg3Data.Q0TangentState94
import ABCFlow.Leg3Trace.Q0Step94

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step94 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step94
  inputBox := box94
  outputBox := box95
  tubeBox := ![![⟨(-192736475040643 : ℚ) / 1152921504606846976, (-81453367021225 : ℚ) / 576460752303423488⟩, ⟨(-254344076489863 : ℚ) / 288230376151711744, (-467918216446843 : ℚ) / 576460752303423488⟩, ⟨(-1048071803153113 : ℚ) / 1152921504606846976, (-966228010772685 : ℚ) / 1152921504606846976⟩], ![⟨(-769778252040003 : ℚ) / 1152921504606846976, (-165304722868107 : ℚ) / 288230376151711744⟩, ⟨(-1031085338211689 : ℚ) / 288230376151711744, (-236282490005387 : ℚ) / 72057594037927936⟩, ⟨(-2052095348815149 : ℚ) / 576460752303423488, (-3750365947431287 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step94_accepted : step94.check = true := by
  apply step94.check_of_parts ABCFlow.Leg3Trace.Q0.step94_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0
