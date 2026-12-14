/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState50
import ABCFlow.Leg2Data.Q3TangentState49
import ABCFlow.Leg2Trace.Q3Step49

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step49 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step49
  inputBox := box49
  outputBox := box50
  tubeBox := ![![⟨(144308719940303 : ℚ) / 1152921504606846976, (169141354347503 : ℚ) / 1152921504606846976⟩, ⟨(-15925641257939 : ℚ) / 144115188075855872, (-106258979786529 : ℚ) / 1152921504606846976⟩, ⟨(103847287055073 : ℚ) / 1152921504606846976, (61462975580585 : ℚ) / 576460752303423488⟩], ![⟨(824931054987305 : ℚ) / 1152921504606846976, (487297944852187 : ℚ) / 576460752303423488⟩, ⟨(-155277556666939 : ℚ) / 144115188075855872, (-141553341773295 : ℚ) / 144115188075855872⟩, ⟨(25532662168755 : ℚ) / 144115188075855872, (88925305728623 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step49_accepted : step49.check = true := by
  apply step49.check_of_parts ABCFlow.Leg2Trace.Q3.step49_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3
