/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState36
import ABCFlow.Leg4Data.Q3TangentState35
import ABCFlow.Leg4Trace.Q3Step35

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step35 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step35
  inputBox := box35
  outputBox := box36
  tubeBox := ![![⟨(14733010892657 : ℚ) / 1152921504606846976, (2130569058555 : ℚ) / 144115188075855872⟩, ⟨(-7955058503725 : ℚ) / 1152921504606846976, (-809598827823 : ℚ) / 144115188075855872⟩, ⟨(5283244285875 : ℚ) / 576460752303423488, (12047289670079 : ℚ) / 1152921504606846976⟩], ![⟨(13163814764597 : ℚ) / 288230376151711744, (33141624815165 : ℚ) / 576460752303423488⟩, ⟨(-197018176450153 : ℚ) / 288230376151711744, (-783816880535055 : ℚ) / 1152921504606846976⟩, ⟨(-341799352885705 : ℚ) / 576460752303423488, (-334410363842469 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step35_accepted : step35.check = true := by
  apply step35.check_of_parts ABCFlow.Leg4Trace.Q3.step35_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3
