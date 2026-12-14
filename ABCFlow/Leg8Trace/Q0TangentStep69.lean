/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState70
import ABCFlow.Leg8Data.Q0TangentState69
import ABCFlow.Leg8Trace.Q0Step69

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step69 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step69
  inputBox := box69
  outputBox := box70
  tubeBox := ![![⟨(191549946259021 : ℚ) / 576460752303423488, (439875395874159 : ℚ) / 1152921504606846976⟩, ⟨(-426060714258475 : ℚ) / 1152921504606846976, (-186037143961169 : ℚ) / 576460752303423488⟩, ⟨(165863173453007 : ℚ) / 1152921504606846976, (230476560766275 : ℚ) / 1152921504606846976⟩], ![⟨(1783435336896555 : ℚ) / 1152921504606846976, (263003302305587 : ℚ) / 144115188075855872⟩, ⟨(-2370360517077187 : ℚ) / 1152921504606846976, (-1023964890580659 : ℚ) / 576460752303423488⟩, ⟨(618098561040481 : ℚ) / 576460752303423488, (1557278028434159 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step69_accepted : step69.check = true := by
  apply step69.check_of_parts ABCFlow.Leg8Trace.Q0.step69_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0
