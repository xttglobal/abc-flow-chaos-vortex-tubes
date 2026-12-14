/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState114
import ABCFlow.Leg2Data.Q2TangentState113
import ABCFlow.Leg2Trace.Q2Step113

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step113 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step113
  inputBox := box113
  outputBox := box114
  tubeBox := ![![⟨(31317796772253 : ℚ) / 576460752303423488, (19967054318093 : ℚ) / 288230376151711744⟩, ⟨(-185388231140233 : ℚ) / 1152921504606846976, (-148045945823665 : ℚ) / 1152921504606846976⟩, ⟨(-282210133583247 : ℚ) / 1152921504606846976, (-32584609853541 : ℚ) / 144115188075855872⟩], ![⟨(177090230205787 : ℚ) / 576460752303423488, (429645774052503 : ℚ) / 1152921504606846976⟩, ⟨(-174377510705345 : ℚ) / 288230376151711744, (-534250425044955 : ℚ) / 1152921504606846976⟩, ⟨(-562320367087077 : ℚ) / 576460752303423488, (-523055505101037 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step113_accepted : step113.check = true := by
  apply step113.check_of_parts ABCFlow.Leg2Trace.Q2.step113_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2
