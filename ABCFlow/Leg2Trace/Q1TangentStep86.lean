/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState87
import ABCFlow.Leg2Data.Q1TangentState86
import ABCFlow.Leg2Trace.Q1Step86

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step86 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step86
  inputBox := box86
  outputBox := box87
  tubeBox := ![![⟨(24400920770873 : ℚ) / 1152921504606846976, (45548517067207 : ℚ) / 1152921504606846976⟩, ⟨(-227087467100515 : ℚ) / 576460752303423488, (-3114328045581 : ℚ) / 9007199254740992⟩, ⟨(-125539246632851 : ℚ) / 288230376151711744, (-3493226288125 : ℚ) / 9007199254740992⟩], ![⟨(1005302749423 : ℚ) / 72057594037927936, (49170772606879 : ℚ) / 576460752303423488⟩, ⟨(-228982048511313 : ℚ) / 144115188075855872, (-1619295207950227 : ℚ) / 1152921504606846976⟩, ⟨(-893429260400053 : ℚ) / 576460752303423488, (-1559424728606239 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step86_accepted : step86.check = true := by
  apply step86.check_of_parts ABCFlow.Leg2Trace.Q1.step86_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1
