/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState71
import ABCFlow.Leg8Data.Q3TangentState70
import ABCFlow.Leg8Trace.Q3Step70

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step70 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step70
  inputBox := box70
  outputBox := box71
  tubeBox := ![![⟨(85384712562655 : ℚ) / 288230376151711744, (98248804480671 : ℚ) / 288230376151711744⟩, ⟨(-382110803184303 : ℚ) / 1152921504606846976, (-333346135528787 : ℚ) / 1152921504606846976⟩, ⟨(112555850882725 : ℚ) / 1152921504606846976, (43403315890713 : ℚ) / 288230376151711744⟩], ![⟨(1564119314328747 : ℚ) / 1152921504606846976, (928570454567887 : ℚ) / 576460752303423488⟩, ⟨(-265321282398081 : ℚ) / 144115188075855872, (-456683025244407 : ℚ) / 288230376151711744⟩, ⟨(982501160469925 : ℚ) / 1152921504606846976, (1286692109559649 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step70_accepted : step70.check = true := by
  apply step70.check_of_parts ABCFlow.Leg8Trace.Q3.step70_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3
