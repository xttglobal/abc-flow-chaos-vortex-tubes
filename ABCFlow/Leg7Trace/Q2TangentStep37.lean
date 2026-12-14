/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState38
import ABCFlow.Leg7Data.Q2TangentState37
import ABCFlow.Leg7Trace.Q2Step37

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step37 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step37
  inputBox := box37
  outputBox := box38
  tubeBox := ![![⟨(11669447109241 : ℚ) / 576460752303423488, (27041141740865 : ℚ) / 1152921504606846976⟩, ⟨(-6758633103525 : ℚ) / 576460752303423488, (-2770805703237 : ℚ) / 288230376151711744⟩, ⟨(8119829724741 : ℚ) / 576460752303423488, (18615259182965 : ℚ) / 1152921504606846976⟩], ![⟨(48302841596333 : ℚ) / 576460752303423488, (117074414627395 : ℚ) / 1152921504606846976⟩, ⟨(-879441027372879 : ℚ) / 1152921504606846976, (-873863233567855 : ℚ) / 1152921504606846976⟩, ⟨(-722371068996273 : ℚ) / 1152921504606846976, (-87349809334339 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step37_accepted : step37.check = true := by
  apply step37.check_of_parts ABCFlow.Leg7Trace.Q2.step37_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2
