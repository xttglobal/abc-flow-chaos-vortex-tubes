/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState88
import ABCFlow.Leg2Data.Q3TangentState87
import ABCFlow.Leg2Trace.Q3Step87

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step87 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step87
  inputBox := box87
  outputBox := box88
  tubeBox := ![![⟨(1455616285547 : ℚ) / 1152921504606846976, (12748487139339 : ℚ) / 576460752303423488⟩, ⟨(-16158382469927 : ℚ) / 36028797018963968, (-226558344034291 : ℚ) / 576460752303423488⟩, ⟨(-563063600057691 : ℚ) / 1152921504606846976, (-15665020496939 : ℚ) / 36028797018963968⟩], ![⟨(-68897179112597 : ℚ) / 1152921504606846976, (5572736765765 : ℚ) / 288230376151711744⟩, ⟨(-2080745915196775 : ℚ) / 1152921504606846976, (-915972917071239 : ℚ) / 576460752303423488⟩, ⟨(-1021596356405835 : ℚ) / 576460752303423488, (-446873270302597 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step87_accepted : step87.check = true := by
  apply step87.check_of_parts ABCFlow.Leg2Trace.Q3.step87_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3
