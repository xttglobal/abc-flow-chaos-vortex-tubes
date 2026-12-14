/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState62
import ABCFlow.N0ReturnData.Q0TangentState61
import ABCFlow.N0ReturnTrace.Q0Step61

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step61 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step61
  inputBox := box61
  outputBox := box62
  tubeBox := ![![⟨(672062665705449 : ℚ) / 1152921504606846976, (702323933957395 : ℚ) / 1152921504606846976⟩, ⟨(-653534929880639 : ℚ) / 1152921504606846976, (-617344542438771 : ℚ) / 1152921504606846976⟩, ⟨(128931740153523 : ℚ) / 288230376151711744, (537678892698049 : ℚ) / 1152921504606846976⟩], ![⟨(3669247925439871 : ℚ) / 1152921504606846976, (3839075222768895 : ℚ) / 1152921504606846976⟩, ⟨(-499055407110409 : ℚ) / 144115188075855872, (-3794266764241979 : ℚ) / 1152921504606846976⟩, ⟨(372405086806233 : ℚ) / 144115188075855872, (3155584843565463 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step61_accepted : step61.check = true := by
  apply step61.check_of_parts ABCFlow.N0ReturnTrace.Q0.step61_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0
