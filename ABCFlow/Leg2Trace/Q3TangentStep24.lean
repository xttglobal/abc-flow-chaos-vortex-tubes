/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState25
import ABCFlow.Leg2Data.Q3TangentState24
import ABCFlow.Leg2Trace.Q3Step24

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step24 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step24
  inputBox := box24
  outputBox := box25
  tubeBox := ![![⟨(3838983078123 : ℚ) / 1152921504606846976, (136078130423 : ℚ) / 36028797018963968⟩, ⟨(-680764847327 : ℚ) / 1152921504606846976, (-527848358983 : ℚ) / 1152921504606846976⟩, ⟨(3623392898679 : ℚ) / 1152921504606846976, (1998524687211 : ℚ) / 576460752303423488⟩], ![⟨(-35219494612755 : ℚ) / 1152921504606846976, (-13364035649297 : ℚ) / 576460752303423488⟩, ⟨(-647034090744963 : ℚ) / 1152921504606846976, (-620702704784767 : ℚ) / 1152921504606846976⟩, ⟨(-18886188779025 : ℚ) / 36028797018963968, (-9062925881421 : ℚ) / 18014398509481984⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step24_accepted : step24.check = true := by
  apply step24.check_of_parts ABCFlow.Leg2Trace.Q3.step24_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3
