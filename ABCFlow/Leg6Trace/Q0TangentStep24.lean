/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState25
import ABCFlow.Leg6Data.Q0TangentState24
import ABCFlow.Leg6Trace.Q0Step24

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step24 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step24
  inputBox := box24
  outputBox := box25
  tubeBox := ![![⟨(-6183827994951 : ℚ) / 576460752303423488, (-10236318768597 : ℚ) / 1152921504606846976⟩, ⟨(-17462130571217 : ℚ) / 576460752303423488, (-32707132016977 : ℚ) / 1152921504606846976⟩, ⟨(-1603628550705 : ℚ) / 144115188075855872, (-10635841831639 : ℚ) / 1152921504606846976⟩], ![⟨(-144379595508065 : ℚ) / 576460752303423488, (-67052050484837 : ℚ) / 288230376151711744⟩, ⟨(708286467563833 : ℚ) / 1152921504606846976, (801728161557993 : ℚ) / 1152921504606846976⟩, ⟨(14136649835187 : ℚ) / 18014398509481984, (1008569327204441 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step24_accepted : step24.check = true := by
  apply step24.check_of_parts ABCFlow.Leg6Trace.Q0.step24_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
