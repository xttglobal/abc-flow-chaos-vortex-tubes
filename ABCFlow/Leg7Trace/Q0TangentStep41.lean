/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState42
import ABCFlow.Leg7Data.Q0TangentState41
import ABCFlow.Leg7Trace.Q0Step41

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step41 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step41
  inputBox := box41
  outputBox := box42
  tubeBox := ![![⟨(42406960182561 : ℚ) / 1152921504606846976, (12357602915831 : ℚ) / 288230376151711744⟩, ⟨(-14577075506543 : ℚ) / 576460752303423488, (-6028118503147 : ℚ) / 288230376151711744⟩, ⟨(14370681583827 : ℚ) / 576460752303423488, (33502593246687 : ℚ) / 1152921504606846976⟩], ![⟨(197674213974981 : ℚ) / 1152921504606846976, (14721310038325 : ℚ) / 72057594037927936⟩, ⟨(-893792391298261 : ℚ) / 1152921504606846976, (-886027233822253 : ℚ) / 1152921504606846976⟩, ⟨(-592224008288441 : ℚ) / 1152921504606846976, (-271353148848561 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step41_accepted : step41.check = true := by
  apply step41.check_of_parts ABCFlow.Leg7Trace.Q0.step41_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0
