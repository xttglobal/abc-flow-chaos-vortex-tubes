/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState93
import ABCFlow.Leg4Data.Q3TangentState92
import ABCFlow.Leg4Trace.Q3Step92

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step92 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step92
  inputBox := box92
  outputBox := box93
  tubeBox := ![![⟨(-46543930354171 : ℚ) / 576460752303423488, (-29726563905721 : ℚ) / 576460752303423488⟩, ⟨(-417159503663385 : ℚ) / 576460752303423488, (-737755264283523 : ℚ) / 1152921504606846976⟩, ⟨(-869501169096253 : ℚ) / 1152921504606846976, (-777420625224509 : ℚ) / 1152921504606846976⟩], ![⟨(-182786901645413 : ℚ) / 576460752303423488, (-64058112738531 : ℚ) / 288230376151711744⟩, ⟨(-1474091149875789 : ℚ) / 576460752303423488, (-81251829143657 : ℚ) / 36028797018963968⟩, ⟨(-2914754381534739 : ℚ) / 1152921504606846976, (-2571893583396379 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step92_accepted : step92.check = true := by
  apply step92.check_of_parts ABCFlow.Leg4Trace.Q3.step92_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3
