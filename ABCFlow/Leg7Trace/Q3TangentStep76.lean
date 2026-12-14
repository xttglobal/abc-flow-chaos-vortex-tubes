/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState77
import ABCFlow.Leg7Data.Q3TangentState76
import ABCFlow.Leg7Trace.Q3Step76

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step76 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step76
  inputBox := box76
  outputBox := box77
  tubeBox := ![![⟨(53720614633415 : ℚ) / 288230376151711744, (240639439119659 : ℚ) / 1152921504606846976⟩, ⟨(-258467632456605 : ℚ) / 1152921504606846976, (-30175686062485 : ℚ) / 144115188075855872⟩, ⟨(-13695318302417 : ℚ) / 144115188075855872, (-66202906954921 : ℚ) / 1152921504606846976⟩], ![⟨(214449455733481 : ℚ) / 288230376151711744, (1013238908511149 : ℚ) / 1152921504606846976⟩, ⟨(-169147124957785 : ℚ) / 144115188075855872, (-1218679139087789 : ℚ) / 1152921504606846976⟩, ⟨(-35588310129871 : ℚ) / 1152921504606846976, (42628850178117 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step76_accepted : step76.check = true := by
  apply step76.check_of_parts ABCFlow.Leg7Trace.Q3.step76_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3
