/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState144
import ABCFlow.Leg6Data.Q0TangentState143
import ABCFlow.Leg6Trace.Q0Step143

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step143 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step143
  inputBox := box143
  outputBox := box144
  tubeBox := ![![⟨(-89186903334897 : ℚ) / 576460752303423488, (-154857645633869 : ℚ) / 1152921504606846976⟩, ⟨(448475586541111 : ℚ) / 1152921504606846976, (251341070315131 : ℚ) / 576460752303423488⟩, ⟨(258430885055611 : ℚ) / 576460752303423488, (584600292656487 : ℚ) / 1152921504606846976⟩], ![⟨(222057310771539 : ℚ) / 1152921504606846976, (305362705374087 : ℚ) / 1152921504606846976⟩, ⟨(-734642000987145 : ℚ) / 576460752303423488, (-335039629093011 : ℚ) / 288230376151711744⟩, ⟨(-17812322571101 : ℚ) / 18014398509481984, (-935389455697839 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step143_accepted : step143.check = true := by
  apply step143.check_of_parts ABCFlow.Leg6Trace.Q0.step143_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
