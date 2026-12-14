/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState57
import ABCFlow.Leg7Data.Q0TangentState56
import ABCFlow.Leg7Trace.Q0Step56

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step56 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step56
  inputBox := box56
  outputBox := box57
  tubeBox := ![![⟨(433269377823021 : ℚ) / 1152921504606846976, (497161955091739 : ℚ) / 1152921504606846976⟩, ⟨(-210825428739297 : ℚ) / 576460752303423488, (-45102361037071 : ℚ) / 144115188075855872⟩, ⟨(328245445834277 : ℚ) / 1152921504606846976, (379266299359151 : ℚ) / 1152921504606846976⟩], ![⟨(2294253318552717 : ℚ) / 1152921504606846976, (661625113366031 : ℚ) / 288230376151711744⟩, ⟨(-682802942780991 : ℚ) / 288230376151711744, (-1201775956399369 : ℚ) / 576460752303423488⟩, ⟨(1575468153054937 : ℚ) / 1152921504606846976, (29791556920763 : ℚ) / 18014398509481984⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step56_accepted : step56.check = true := by
  apply step56.check_of_parts ABCFlow.Leg7Trace.Q0.step56_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0
