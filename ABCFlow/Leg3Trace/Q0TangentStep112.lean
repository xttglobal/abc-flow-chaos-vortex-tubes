/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState113
import ABCFlow.Leg3Data.Q0TangentState112
import ABCFlow.Leg3Trace.Q0Step112

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step112 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step112
  inputBox := box112
  outputBox := box113
  tubeBox := ![![⟨(10804148728195 : ℚ) / 288230376151711744, (59143613085763 : ℚ) / 1152921504606846976⟩, ⟨(-53359310038921 : ℚ) / 288230376151711744, (-175711999680549 : ℚ) / 1152921504606846976⟩, ⟨(-72260585346711 : ℚ) / 288230376151711744, (-262180846843641 : ℚ) / 1152921504606846976⟩], ![⟨(284285037627673 : ℚ) / 1152921504606846976, (176491975007547 : ℚ) / 576460752303423488⟩, ⟨(-426529687797757 : ℚ) / 576460752303423488, (-342131688215339 : ℚ) / 576460752303423488⟩, ⟨(-1183404281078435 : ℚ) / 1152921504606846976, (-539267523852905 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step112_accepted : step112.check = true := by
  apply step112.check_of_parts ABCFlow.Leg3Trace.Q0.step112_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0
