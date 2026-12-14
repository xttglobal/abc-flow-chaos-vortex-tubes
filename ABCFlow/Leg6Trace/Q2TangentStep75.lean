/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState76
import ABCFlow.Leg6Data.Q2TangentState75
import ABCFlow.Leg6Trace.Q2Step75

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step75 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step75
  inputBox := box75
  outputBox := box76
  tubeBox := ![![⟨(-25620571904055 : ℚ) / 576460752303423488, (-42956548547269 : ℚ) / 1152921504606846976⟩, ⟨(-40080517439107 : ℚ) / 576460752303423488, (-36536261274065 : ℚ) / 576460752303423488⟩, ⟨(3170469109039 : ℚ) / 1152921504606846976, (863928825497 : ℚ) / 72057594037927936⟩], ![⟨(-210284622361701 : ℚ) / 576460752303423488, (-42782528423775 : ℚ) / 144115188075855872⟩, ⟨(-942945032515387 : ℚ) / 1152921504606846976, (-442811926521479 : ℚ) / 576460752303423488⟩, ⟨(-105055845291993 : ℚ) / 1152921504606846976, (3017885882767 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step75_accepted : step75.check = true := by
  apply step75.check_of_parts ABCFlow.Leg6Trace.Q2.step75_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
