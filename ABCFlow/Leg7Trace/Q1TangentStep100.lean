/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState101
import ABCFlow.Leg7Data.Q1TangentState100
import ABCFlow.Leg7Trace.Q1Step100

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step100 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step100
  inputBox := box100
  outputBox := box101
  tubeBox := ![![⟨(-277105967687427 : ℚ) / 1152921504606846976, (-255927742668937 : ℚ) / 1152921504606846976⟩, ⟨(-325091955182161 : ℚ) / 288230376151711744, (-603899086869205 : ℚ) / 576460752303423488⟩, ⟨(-1368674422658393 : ℚ) / 1152921504606846976, (-1280750138868713 : ℚ) / 1152921504606846976⟩], ![⟨(-112433576603365 : ℚ) / 144115188075855872, (-802707547273149 : ℚ) / 1152921504606846976⟩, ⟨(-2309312776135709 : ℚ) / 576460752303423488, (-4264829661413167 : ℚ) / 1152921504606846976⟩, ⟨(-4719406394095847 : ℚ) / 1152921504606846976, (-2193124740860501 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step100_accepted : step100.check = true := by
  apply step100.check_of_parts ABCFlow.Leg7Trace.Q1.step100_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1
