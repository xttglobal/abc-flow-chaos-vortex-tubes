/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState103
import ABCFlow.Leg7Data.Q0TangentState102
import ABCFlow.Leg7Trace.Q0Step102

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step102 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step102
  inputBox := box102
  outputBox := box103
  tubeBox := ![![⟨(-58255882440781 : ℚ) / 288230376151711744, (-100034622697023 : ℚ) / 576460752303423488⟩, ⟨(-1117534838960037 : ℚ) / 1152921504606846976, (-500447518921477 : ℚ) / 576460752303423488⟩, ⟨(-596274229033335 : ℚ) / 576460752303423488, (-1075057502990643 : ℚ) / 1152921504606846976⟩], ![⟨(-714654635557857 : ℚ) / 1152921504606846976, (-582803878953455 : ℚ) / 1152921504606846976⟩, ⟨(-989718156211821 : ℚ) / 288230376151711744, (-1763191706106855 : ℚ) / 576460752303423488⟩, ⟨(-4093906224118221 : ℚ) / 1152921504606846976, (-457961178610733 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step102_accepted : step102.check = true := by
  apply step102.check_of_parts ABCFlow.Leg7Trace.Q0.step102_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0
