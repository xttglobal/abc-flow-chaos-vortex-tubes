/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState117
import ABCFlow.Leg3Data.Q0TangentState116
import ABCFlow.Leg3Trace.Q0Step116

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step116 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step116
  inputBox := box116
  outputBox := box117
  tubeBox := ![![⟨(103973442064037 : ℚ) / 1152921504606846976, (31254569119335 : ℚ) / 288230376151711744⟩, ⟨(-86166912466863 : ℚ) / 1152921504606846976, (-25852519125275 : ℚ) / 576460752303423488⟩, ⟨(-61586669843563 : ℚ) / 288230376151711744, (-241056492948903 : ℚ) / 1152921504606846976⟩], ![⟨(8464100824115 : ℚ) / 18014398509481984, (161489132290961 : ℚ) / 288230376151711744⟩, ⟨(-72467631233365 : ℚ) / 288230376151711744, (-61530143248223 : ℚ) / 576460752303423488⟩, ⟨(-68569914094079 : ℚ) / 72057594037927936, (-521769525322831 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step116_accepted : step116.check = true := by
  apply step116.check_of_parts ABCFlow.Leg3Trace.Q0.step116_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0
