/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState19
import ABCFlow.Leg7Data.Q2TangentState18
import ABCFlow.Leg7Trace.Q2Step18

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step18 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step18
  inputBox := box18
  outputBox := box19
  tubeBox := ![![⟨(964608945367 : ℚ) / 576460752303423488, (550323470685 : ℚ) / 288230376151711744⟩, ⟨(-55544354443 : ℚ) / 144115188075855872, (-94341015161 : ℚ) / 288230376151711744⟩, ⟨(549079023673 : ℚ) / 288230376151711744, (150001518401 : ℚ) / 72057594037927936⟩], ![⟨(-97340265653837 : ℚ) / 1152921504606846976, (-10385486980917 : ℚ) / 144115188075855872⟩, ⟨(-495731361805981 : ℚ) / 1152921504606846976, (-465866329627491 : ℚ) / 1152921504606846976⟩, ⟨(-29284727109463 : ℚ) / 72057594037927936, (-439660639402759 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step18_accepted : step18.check = true := by
  apply step18.check_of_parts ABCFlow.Leg7Trace.Q2.step18_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2
