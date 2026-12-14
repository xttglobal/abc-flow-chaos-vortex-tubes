/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState7
import ABCFlow.Leg7Data.Q2TangentState6
import ABCFlow.Leg7Trace.Q2Step6

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step6 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step6
  inputBox := box6
  outputBox := box7
  tubeBox := ![![⟨(-265194651683 : ℚ) / 576460752303423488, (-96118477045 : ℚ) / 288230376151711744⟩, ⟨(-1995028952331 : ℚ) / 1152921504606846976, (-1896610440021 : ℚ) / 1152921504606846976⟩, ⟨(277845342177 : ℚ) / 288230376151711744, (615114784319 : ℚ) / 576460752303423488⟩], ![⟨(-348744946888037 : ℚ) / 1152921504606846976, (-330166729473405 : ℚ) / 1152921504606846976⟩, ⟨(-137387789861807 : ℚ) / 1152921504606846976, (-93789892510369 : ℚ) / 1152921504606846976⟩, ⟨(-127846325760257 : ℚ) / 1152921504606846976, (-102688026203205 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step6_accepted : step6.check = true := by
  apply step6.check_of_parts ABCFlow.Leg7Trace.Q2.step6_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2
