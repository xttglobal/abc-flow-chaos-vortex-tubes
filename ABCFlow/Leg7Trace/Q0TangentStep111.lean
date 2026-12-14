/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState112
import ABCFlow.Leg7Data.Q0TangentState111
import ABCFlow.Leg7Trace.Q0Step111

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step111 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step111
  inputBox := box111
  outputBox := box112
  tubeBox := ![![⟨(17203288084093 : ℚ) / 1152921504606846976, (39786172324243 : ℚ) / 1152921504606846976⟩, ⟨(-367912992842597 : ℚ) / 1152921504606846976, (-310181360630181 : ℚ) / 1152921504606846976⟩, ⟨(-439194676399903 : ℚ) / 1152921504606846976, (-387408828910015 : ℚ) / 1152921504606846976⟩], ![⟨(186858613005493 : ℚ) / 1152921504606846976, (268806293819733 : ℚ) / 1152921504606846976⟩, ⟨(-654386603945629 : ℚ) / 576460752303423488, (-136001587488931 : ℚ) / 144115188075855872⟩, ⟨(-1536133497668979 : ℚ) / 1152921504606846976, (-676626758365561 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step111_accepted : step111.check = true := by
  apply step111.check_of_parts ABCFlow.Leg7Trace.Q0.step111_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0
