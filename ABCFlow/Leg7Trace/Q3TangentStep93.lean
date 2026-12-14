/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState94
import ABCFlow.Leg7Data.Q3TangentState93
import ABCFlow.Leg7Trace.Q3Step93

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step93 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step93
  inputBox := box93
  outputBox := box94
  tubeBox := ![![⟨(-45016177879863 : ℚ) / 288230376151711744, (-69401764123605 : ℚ) / 576460752303423488⟩, ⟨(-1129250399392191 : ℚ) / 1152921504606846976, (-1016212513614811 : ℚ) / 1152921504606846976⟩, ⟨(-582814316084121 : ℚ) / 576460752303423488, (-527818185011301 : ℚ) / 576460752303423488⟩], ![⟨(-673085215328409 : ℚ) / 1152921504606846976, (-67110550991847 : ℚ) / 144115188075855872⟩, ⟨(-4070010151308771 : ℚ) / 1152921504606846976, (-3650736864337881 : ℚ) / 1152921504606846976⟩, ⟨(-4015735593895255 : ℚ) / 1152921504606846976, (-3596126513164937 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step93_accepted : step93.check = true := by
  apply step93.check_of_parts ABCFlow.Leg7Trace.Q3.step93_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3
