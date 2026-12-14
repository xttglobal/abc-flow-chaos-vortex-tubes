/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState81
import ABCFlow.Leg4Data.Q2TangentState80
import ABCFlow.Leg4Trace.Q2Step80

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step80 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step80
  inputBox := box80
  outputBox := box81
  tubeBox := ![![⟨(134192909236465 : ℚ) / 1152921504606846976, (73316582603875 : ℚ) / 576460752303423488⟩, ⟨(-218005900467753 : ℚ) / 1152921504606846976, (-208099141308201 : ℚ) / 1152921504606846976⟩, ⟨(-6481435108991 : ℚ) / 36028797018963968, (-87673379506935 : ℚ) / 576460752303423488⟩], ![⟨(459377695150241 : ℚ) / 1152921504606846976, (533386053663159 : ℚ) / 1152921504606846976⟩, ⟨(-238018097920779 : ℚ) / 288230376151711744, (-463943140689463 : ℚ) / 576460752303423488⟩, ⟨(-15989850503951 : ℚ) / 36028797018963968, (-372798140294705 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step80_accepted : step80.check = true := by
  apply step80.check_of_parts ABCFlow.Leg4Trace.Q2.step80_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2
