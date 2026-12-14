/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState30
import ABCFlow.Leg2Data.Q0TangentState29
import ABCFlow.Leg2Trace.Q0Step29

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step29 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step29
  inputBox := box29
  outputBox := box30
  tubeBox := ![![⟨(7313887446695 : ℚ) / 1152921504606846976, (8365792339575 : ℚ) / 1152921504606846976⟩, ⟨(-2446119136949 : ℚ) / 1152921504606846976, (-1917540729299 : ℚ) / 1152921504606846976⟩, ⟨(6008398663255 : ℚ) / 1152921504606846976, (418206112507 : ℚ) / 72057594037927936⟩], ![⟨(508725341403 : ℚ) / 144115188075855872, (12667347701733 : ℚ) / 1152921504606846976⟩, ⟨(-373656016184805 : ℚ) / 576460752303423488, (-182141796947251 : ℚ) / 288230376151711744⟩, ⟨(-85404036570131 : ℚ) / 144115188075855872, (-83702142057593 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step29_accepted : step29.check = true := by
  apply step29.check_of_parts ABCFlow.Leg2Trace.Q0.step29_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0
