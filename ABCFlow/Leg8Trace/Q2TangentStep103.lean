/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState104
import ABCFlow.Leg8Data.Q2TangentState103
import ABCFlow.Leg8Trace.Q2Step103

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step103 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step103
  inputBox := box103
  outputBox := box104
  tubeBox := ![![⟨(-20407696084327 : ℚ) / 144115188075855872, (-32562579102949 : ℚ) / 288230376151711744⟩, ⟨(-429412527617067 : ℚ) / 576460752303423488, (-375514432716867 : ℚ) / 576460752303423488⟩, ⟨(-231936058245625 : ℚ) / 288230376151711744, (-408631605864611 : ℚ) / 576460752303423488⟩], ![⟨(-111485755377061 : ℚ) / 288230376151711744, (-81154129825863 : ℚ) / 288230376151711744⟩, ⟨(-2937970948018073 : ℚ) / 1152921504606846976, (-1279036580373301 : ℚ) / 576460752303423488⟩, ⟨(-3072063122507867 : ℚ) / 1152921504606846976, (-336151355697561 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step103_accepted : step103.check = true := by
  apply step103.check_of_parts ABCFlow.Leg8Trace.Q2.step103_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2
