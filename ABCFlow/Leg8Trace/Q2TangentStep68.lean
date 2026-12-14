/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState69
import ABCFlow.Leg8Data.Q2TangentState68
import ABCFlow.Leg8Trace.Q2Step68

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step68 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step68
  inputBox := box68
  outputBox := box69
  tubeBox := ![![⟨(434759637848387 : ℚ) / 1152921504606846976, (30981896287133 : ℚ) / 72057594037927936⟩, ⟨(-478661728702227 : ℚ) / 1152921504606846976, (-421060676741991 : ℚ) / 1152921504606846976⟩, ⟨(227082851605081 : ℚ) / 1152921504606846976, (294026234752763 : ℚ) / 1152921504606846976⟩], ![⟨(2081807860323039 : ℚ) / 1152921504606846976, (606905782461991 : ℚ) / 288230376151711744⟩, ⟨(-2693697629412337 : ℚ) / 1152921504606846976, (-1174847616344373 : ℚ) / 576460752303423488⟩, ⟨(1542824948633387 : ℚ) / 1152921504606846976, (1877633282912973 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step68_accepted : step68.check = true := by
  apply step68.check_of_parts ABCFlow.Leg8Trace.Q2.step68_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2
