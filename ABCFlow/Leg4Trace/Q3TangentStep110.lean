/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState111
import ABCFlow.Leg4Data.Q3TangentState110
import ABCFlow.Leg4Trace.Q3Step110

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step110 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step110
  inputBox := box110
  outputBox := box111
  tubeBox := ![![⟨(-3942750191329 : ℚ) / 288230376151711744, (7182249354555 : ℚ) / 1152921504606846976⟩, ⟨(-424179048426111 : ℚ) / 1152921504606846976, (-90185251300613 : ℚ) / 288230376151711744⟩, ⟨(-242068483939301 : ℚ) / 576460752303423488, (-422521758360993 : ℚ) / 1152921504606846976⟩], ![⟨(21157557651763 : ℚ) / 576460752303423488, (62268083512841 : ℚ) / 576460752303423488⟩, ⟨(-186366989935903 : ℚ) / 144115188075855872, (-1254887519502055 : ℚ) / 1152921504606846976⟩, ⟨(-1665158895632259 : ℚ) / 1152921504606846976, (-1446488554115235 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step110_accepted : step110.check = true := by
  apply step110.check_of_parts ABCFlow.Leg4Trace.Q3.step110_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3
