/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState82
import ABCFlow.N0ReturnData.Q0TangentState81
import ABCFlow.N0ReturnTrace.Q0Step81

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step81 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step81
  inputBox := box81
  outputBox := box82
  tubeBox := ![![⟨(27851580772429 : ℚ) / 288230376151711744, (62094847637595 : ℚ) / 576460752303423488⟩, ⟨(-271955572221315 : ℚ) / 1152921504606846976, (-124296019977889 : ℚ) / 576460752303423488⟩, ⟨(-301478477894753 : ℚ) / 1152921504606846976, (-132452424687921 : ℚ) / 576460752303423488⟩], ![⟨(170758010733561 : ℚ) / 576460752303423488, (25333110859665 : ℚ) / 72057594037927936⟩, ⟨(-560374498595999 : ℚ) / 576460752303423488, (-525501644978117 : ℚ) / 576460752303423488⟩, ⟨(-445020596237123 : ℚ) / 576460752303423488, (-370286452966631 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step81_accepted : step81.check = true := by
  apply step81.check_of_parts ABCFlow.N0ReturnTrace.Q0.step81_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0
