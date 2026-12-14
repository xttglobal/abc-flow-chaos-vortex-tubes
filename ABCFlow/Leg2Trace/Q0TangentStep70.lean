/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState71
import ABCFlow.Leg2Data.Q0TangentState70
import ABCFlow.Leg2Trace.Q0Step70

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step70 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step70
  inputBox := box70
  outputBox := box71
  tubeBox := ![![⟨(36383652696349 : ℚ) / 144115188075855872, (167398111031843 : ℚ) / 576460752303423488⟩, ⟨(-162832542442067 : ℚ) / 576460752303423488, (-142136820656421 : ℚ) / 576460752303423488⟩, ⟨(91840976758331 : ℚ) / 1152921504606846976, (72032895674857 : ℚ) / 576460752303423488⟩], ![⟨(1502461011618039 : ℚ) / 1152921504606846976, (892389613027589 : ℚ) / 576460752303423488⟩, ⟨(-2046941827959415 : ℚ) / 1152921504606846976, (-440413189062311 : ℚ) / 288230376151711744⟩, ⟨(467777498010771 : ℚ) / 576460752303423488, (1229781199548159 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step70_accepted : step70.check = true := by
  apply step70.check_of_parts ABCFlow.Leg2Trace.Q0.step70_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0
