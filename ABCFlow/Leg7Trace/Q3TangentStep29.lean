/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState30
import ABCFlow.Leg7Data.Q3TangentState29
import ABCFlow.Leg7Trace.Q3Step29

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step29 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step29
  inputBox := box29
  outputBox := box30
  tubeBox := ![![⟨(481533036109 : ℚ) / 72057594037927936, (2198207353095 : ℚ) / 288230376151711744⟩, ⟨(-1230432806491 : ℚ) / 576460752303423488, (-1937443424985 : ℚ) / 1152921504606846976⟩, ⟨(6338229177315 : ℚ) / 1152921504606846976, (1761725750045 : ℚ) / 288230376151711744⟩], ![⟨(3047911813691 : ℚ) / 1152921504606846976, (11297413037775 : ℚ) / 1152921504606846976⟩, ⟨(-798850886983885 : ℚ) / 1152921504606846976, (-775415516823385 : ℚ) / 1152921504606846976⟩, ⟨(-739558337176897 : ℚ) / 1152921504606846976, (-721085039059847 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step29_accepted : step29.check = true := by
  apply step29.check_of_parts ABCFlow.Leg7Trace.Q3.step29_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3
