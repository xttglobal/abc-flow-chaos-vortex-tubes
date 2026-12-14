/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState108
import ABCFlow.N0ReturnData.Q1TangentState107
import ABCFlow.N0ReturnTrace.Q1Step107

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step107 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step107
  inputBox := box107
  outputBox := box108
  tubeBox := ![![⟨(-43856140121149 : ℚ) / 1152921504606846976, (-9358099232993 : ℚ) / 576460752303423488⟩, ⟨(-478420588133337 : ℚ) / 1152921504606846976, (-204515779187729 : ℚ) / 576460752303423488⟩, ⟨(-533651897939435 : ℚ) / 1152921504606846976, (-231444592010669 : ℚ) / 576460752303423488⟩], ![⟨(-43955251000637 : ℚ) / 1152921504606846976, (1531983279689 : ℚ) / 36028797018963968⟩, ⟨(-869548952669165 : ℚ) / 576460752303423488, (-1477307474757645 : ℚ) / 1152921504606846976⟩, ⟨(-234988689209185 : ℚ) / 144115188075855872, (-812239288708725 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step107_accepted : step107.check = true := by
  apply step107.check_of_parts ABCFlow.N0ReturnTrace.Q1.step107_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1
