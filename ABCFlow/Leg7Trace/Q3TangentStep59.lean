/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState60
import ABCFlow.Leg7Data.Q3TangentState59
import ABCFlow.Leg7Trace.Q3Step59

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step59 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step59
  inputBox := box59
  outputBox := box60
  tubeBox := ![![⟨(156278335388465 : ℚ) / 288230376151711744, (346807667572983 : ℚ) / 576460752303423488⟩, ⟨(-617688873438055 : ℚ) / 1152921504606846976, (-549243562612427 : ℚ) / 1152921504606846976⟩, ⟨(480935487004987 : ℚ) / 1152921504606846976, (535676867281065 : ℚ) / 1152921504606846976⟩], ![⟨(3359197495797639 : ℚ) / 1152921504606846976, (1871179710123267 : ℚ) / 576460752303423488⟩, ⟨(-3808579747571553 : ℚ) / 1152921504606846976, (-857693106942479 : ℚ) / 288230376151711744⟩, ⟨(2581439982194897 : ℚ) / 1152921504606846976, (183887643083705 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step59_accepted : step59.check = true := by
  apply step59.check_of_parts ABCFlow.Leg7Trace.Q3.step59_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3
