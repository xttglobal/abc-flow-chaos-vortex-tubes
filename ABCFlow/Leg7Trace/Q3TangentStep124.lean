/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState125
import ABCFlow.Leg7Data.Q3TangentState124
import ABCFlow.Leg7Trace.Q3Step124

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step124 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step124
  inputBox := box124
  outputBox := box125
  tubeBox := ![![⟨(195858416331861 : ℚ) / 576460752303423488, (467716866855407 : ℚ) / 1152921504606846976⟩, ⟨(116356430931333 : ℚ) / 576460752303423488, (19551473713113 : ℚ) / 72057594037927936⟩, ⟨(-560867969737285 : ℚ) / 1152921504606846976, (-121390549635677 : ℚ) / 288230376151711744⟩], ![⟨(842426573567997 : ℚ) / 576460752303423488, (2039670528898565 : ℚ) / 1152921504606846976⟩, ⟨(1102961695111651 : ℚ) / 1152921504606846976, (1469160333602859 : ℚ) / 1152921504606846976⟩, ⟨(-151110664804885 : ℚ) / 72057594037927936, (-511047594540449 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step124_accepted : step124.check = true := by
  apply step124.check_of_parts ABCFlow.Leg7Trace.Q3.step124_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3
