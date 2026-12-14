/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState123
import ABCFlow.Leg7Data.Q0TangentState122
import ABCFlow.Leg7Trace.Q0Step122

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step122 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step122
  inputBox := box122
  outputBox := box123
  tubeBox := ![![⟨(36086547614695 : ℚ) / 144115188075855872, (345719097693563 : ℚ) / 1152921504606846976⟩, ⟨(114128484831429 : ℚ) / 1152921504606846976, (179322325476959 : ℚ) / 1152921504606846976⟩, ⟨(-446256217239309 : ℚ) / 1152921504606846976, (-392977221758907 : ℚ) / 1152921504606846976⟩], ![⟨(1235227968233653 : ℚ) / 1152921504606846976, (1496912877634023 : ℚ) / 1152921504606846976⟩, ⟨(593218228492667 : ℚ) / 1152921504606846976, (441083039873459 : ℚ) / 576460752303423488⟩, ⟨(-1870476189532973 : ℚ) / 1152921504606846976, (-400421095948819 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step122_accepted : step122.check = true := by
  apply step122.check_of_parts ABCFlow.Leg7Trace.Q0.step122_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0
