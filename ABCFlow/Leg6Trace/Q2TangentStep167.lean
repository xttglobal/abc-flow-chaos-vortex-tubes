/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState168
import ABCFlow.Leg6Data.Q2TangentState167
import ABCFlow.Leg6Trace.Q2Step167

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step167 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step167
  inputBox := box167
  outputBox := box168
  tubeBox := ![![⟨(62656153601737 : ℚ) / 1152921504606846976, (106505350798889 : ℚ) / 1152921504606846976⟩, ⟨(741453183887365 : ℚ) / 1152921504606846976, (869355148855157 : ℚ) / 1152921504606846976⟩, ⟨(407217028214165 : ℚ) / 576460752303423488, (948897221419671 : ℚ) / 1152921504606846976⟩], ![⟨(-20930174210561 : ℚ) / 576460752303423488, (81072664739543 : ℚ) / 1152921504606846976⟩, ⟨(-1125194122136683 : ℚ) / 576460752303423488, (-948258125705871 : ℚ) / 576460752303423488⟩, ⟨(-564056466219671 : ℚ) / 288230376151711744, (-1899143897066607 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step167_accepted : step167.check = true := by
  apply step167.check_of_parts ABCFlow.Leg6Trace.Q2.step167_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
