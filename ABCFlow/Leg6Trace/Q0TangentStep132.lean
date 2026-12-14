/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState133
import ABCFlow.Leg6Data.Q0TangentState132
import ABCFlow.Leg6Trace.Q0Step132

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step132 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step132
  inputBox := box132
  outputBox := box133
  tubeBox := ![![⟨(-484231760513961 : ℚ) / 1152921504606846976, (-211640957526025 : ℚ) / 576460752303423488⟩, ⟨(402891118686685 : ℚ) / 1152921504606846976, (228603230873283 : ℚ) / 576460752303423488⟩, ⟨(-7315617964401 : ℚ) / 72057594037927936, (-19162192388529 : ℚ) / 576460752303423488⟩], ![⟨(365771089420847 : ℚ) / 288230376151711744, (443835503228357 : ℚ) / 288230376151711744⟩, ⟨(-1097949553058103 : ℚ) / 576460752303423488, (-471133087142539 : ℚ) / 288230376151711744⟩, ⟨(27874717582137 : ℚ) / 36028797018963968, (606820221089289 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step132_accepted : step132.check = true := by
  apply step132.check_of_parts ABCFlow.Leg6Trace.Q0.step132_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
