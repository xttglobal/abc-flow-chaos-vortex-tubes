/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState26
import ABCFlow.Leg7Data.Q1TangentState25
import ABCFlow.Leg7Trace.Q1Step25

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step25 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step25
  inputBox := box25
  outputBox := box26
  tubeBox := ![![⟨(2315900100187 : ℚ) / 576460752303423488, (2624932492967 : ℚ) / 576460752303423488⟩, ⟨(-923335508543 : ℚ) / 1152921504606846976, (-721757313193 : ℚ) / 1152921504606846976⟩, ⟨(4236324069635 : ℚ) / 1152921504606846976, (584555457771 : ℚ) / 144115188075855872⟩], ![⟨(-27532675931545 : ℚ) / 1152921504606846976, (-612644476709 : ℚ) / 36028797018963968⟩, ⟨(-702800287684435 : ℚ) / 1152921504606846976, (-673668026812103 : ℚ) / 1152921504606846976⟩, ⟨(-661778810250211 : ℚ) / 1152921504606846976, (-158805761435699 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step25_accepted : step25.check = true := by
  apply step25.check_of_parts ABCFlow.Leg7Trace.Q1.step25_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1
