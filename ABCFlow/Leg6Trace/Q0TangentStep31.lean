/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState32
import ABCFlow.Leg6Data.Q0TangentState31
import ABCFlow.Leg6Trace.Q0Step31

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step31 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step31
  inputBox := box31
  outputBox := box32
  tubeBox := ![![⟨(1605308885117 : ℚ) / 288230376151711744, (9228339115585 : ℚ) / 1152921504606846976⟩, ⟨(-660721699195 : ℚ) / 18014398509481984, (-41221665837283 : ℚ) / 1152921504606846976⟩, ⟨(-9439239349963 : ℚ) / 576460752303423488, (-17289199570451 : ℚ) / 1152921504606846976⟩], ![⟨(-245573021144157 : ℚ) / 1152921504606846976, (-102436353447313 : ℚ) / 576460752303423488⟩, ⟨(271049294801275 : ℚ) / 288230376151711744, (1128330522886421 : ℚ) / 1152921504606846976⟩, ⟨(656199800877389 : ℚ) / 576460752303423488, (676938522193095 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step31_accepted : step31.check = true := by
  apply step31.check_of_parts ABCFlow.Leg6Trace.Q0.step31_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
