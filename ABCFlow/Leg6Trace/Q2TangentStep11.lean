/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState12
import ABCFlow.Leg6Data.Q2TangentState11
import ABCFlow.Leg6Trace.Q2Step11

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step11 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step11
  inputBox := box11
  outputBox := box12
  tubeBox := ![![⟨(-16216529350441 : ℚ) / 1152921504606846976, (-15675620293201 : ℚ) / 1152921504606846976⟩, ⟨(-14637241950197 : ℚ) / 1152921504606846976, (-211122034099 : ℚ) / 18014398509481984⟩, ⟨(1197201994311 : ℚ) / 1152921504606846976, (337741305065 : ℚ) / 288230376151711744⟩], ![⟨(-63503274341549 : ℚ) / 1152921504606846976, (-26767607337625 : ℚ) / 576460752303423488⟩, ⟨(150391212332347 : ℚ) / 1152921504606846976, (40953430431289 : ℚ) / 288230376151711744⟩, ⟨(21731434255295 : ℚ) / 144115188075855872, (99289715550865 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step11_accepted : step11.check = true := by
  apply step11.check_of_parts ABCFlow.Leg6Trace.Q2.step11_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
