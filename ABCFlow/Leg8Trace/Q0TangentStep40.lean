/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState41
import ABCFlow.Leg8Data.Q0TangentState40
import ABCFlow.Leg8Trace.Q0Step40

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step40 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step40
  inputBox := box40
  outputBox := box41
  tubeBox := ![![⟨(20083838848351 : ℚ) / 576460752303423488, (11704642416077 : ℚ) / 288230376151711744⟩, ⟨(-855848730483 : ℚ) / 36028797018963968, (-22611856171103 : ℚ) / 1152921504606846976⟩, ⟨(3433753381133 : ℚ) / 144115188075855872, (249861579025 : ℚ) / 9007199254740992⟩], ![⟨(89253728534151 : ℚ) / 576460752303423488, (213177754007711 : ℚ) / 1152921504606846976⟩, ⟨(-820396721814423 : ℚ) / 1152921504606846976, (-101711623246543 : ℚ) / 144115188075855872⟩, ⟨(-271638142167813 : ℚ) / 576460752303423488, (-248922123864511 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step40_accepted : step40.check = true := by
  apply step40.check_of_parts ABCFlow.Leg8Trace.Q0.step40_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0
