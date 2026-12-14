/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState125
import ABCFlow.Leg8Data.Q0TangentState124
import ABCFlow.Leg8Trace.Q0Step124

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step124 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step124
  inputBox := box124
  outputBox := box125
  tubeBox := ![![⟨(109487088122331 : ℚ) / 288230376151711744, (518834603869131 : ℚ) / 1152921504606846976⟩, ⟨(292864308576329 : ℚ) / 1152921504606846976, (187421407443211 : ℚ) / 576460752303423488⟩, ⟨(-604816170282195 : ℚ) / 1152921504606846976, (-32786258029993 : ℚ) / 72057594037927936⟩], ![⟨(1790816687140257 : ℚ) / 1152921504606846976, (1073890986110507 : ℚ) / 576460752303423488⟩, ⟨(1297432039028945 : ℚ) / 1152921504606846976, (826733573760083 : ℚ) / 576460752303423488⟩, ⟨(-2496889769476777 : ℚ) / 1152921504606846976, (-531286019796301 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step124_accepted : step124.check = true := by
  apply step124.check_of_parts ABCFlow.Leg8Trace.Q0.step124_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0
