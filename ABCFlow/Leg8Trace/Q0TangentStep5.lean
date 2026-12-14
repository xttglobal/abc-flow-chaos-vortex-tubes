/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState6
import ABCFlow.Leg8Data.Q0TangentState5
import ABCFlow.Leg8Trace.Q0Step5

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step5 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step5
  inputBox := box5
  outputBox := box6
  tubeBox := ![![⟨(-327956684819 : ℚ) / 576460752303423488, (-67316380631 : ℚ) / 144115188075855872⟩, ⟨(-66703666535 : ℚ) / 36028797018963968, (-519288289575 : ℚ) / 288230376151711744⟩, ⟨(523904944447 : ℚ) / 576460752303423488, (1211135766129 : ℚ) / 1152921504606846976⟩], ![⟨(-364814718660195 : ℚ) / 1152921504606846976, (-351210147572545 : ℚ) / 1152921504606846976⟩, ⟨(-101090884280531 : ℚ) / 1152921504606846976, (-6817211000881 : ℚ) / 144115188075855872⟩, ⟨(-48079840805691 : ℚ) / 576460752303423488, (-36330769515 : ℚ) / 562949953421312⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step5_accepted : step5.check = true := by
  apply step5.check_of_parts ABCFlow.Leg8Trace.Q0.step5_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0
