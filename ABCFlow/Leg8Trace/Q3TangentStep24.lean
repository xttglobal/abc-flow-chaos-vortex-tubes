/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState25
import ABCFlow.Leg8Data.Q3TangentState24
import ABCFlow.Leg8Trace.Q3Step24

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step24 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step24
  inputBox := box24
  outputBox := box25
  tubeBox := ![![⟨(1094320628911 : ℚ) / 288230376151711744, (4964118781369 : ℚ) / 1152921504606846976⟩, ⟨(-387639186035 : ℚ) / 576460752303423488, (-150608153993 : ℚ) / 288230376151711744⟩, ⟨(2064868284571 : ℚ) / 576460752303423488, (2277698527147 : ℚ) / 576460752303423488⟩], ![⟨(-35178924989791 : ℚ) / 1152921504606846976, (-26696112092137 : ℚ) / 1152921504606846976⟩, ⟨(-649826571962119 : ℚ) / 1152921504606846976, (-623148108166387 : ℚ) / 1152921504606846976⟩, ⟨(-303767165405059 : ℚ) / 576460752303423488, (-145721606588173 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step24_accepted : step24.check = true := by
  apply step24.check_of_parts ABCFlow.Leg8Trace.Q3.step24_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3
