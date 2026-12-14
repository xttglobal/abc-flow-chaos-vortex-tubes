/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState7
import ABCFlow.Leg2Data.Q3TangentState6
import ABCFlow.Leg2Trace.Q3Step6

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step6 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step6
  inputBox := box6
  outputBox := box7
  tubeBox := ![![⟨(-58835333133 : ℚ) / 144115188075855872, (-169446019517 : ℚ) / 576460752303423488⟩, ⟨(-908965318161 : ℚ) / 576460752303423488, (-1725659361409 : ℚ) / 1152921504606846976⟩, ⟨(257303124879 : ℚ) / 288230376151711744, (1140362499823 : ℚ) / 1152921504606846976⟩], ![⟨(-175810591562705 : ℚ) / 576460752303423488, (-83273937230909 : ℚ) / 288230376151711744⟩, ⟨(-141961620961337 : ℚ) / 1152921504606846976, (-98198936001339 : ℚ) / 1152921504606846976⟩, ⟨(-119967529027541 : ℚ) / 1152921504606846976, (-95417536507395 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step6_accepted : step6.check = true := by
  apply step6.check_of_parts ABCFlow.Leg2Trace.Q3.step6_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3
