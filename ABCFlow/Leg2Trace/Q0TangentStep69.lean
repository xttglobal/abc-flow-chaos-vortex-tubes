/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState70
import ABCFlow.Leg2Data.Q0TangentState69
import ABCFlow.Leg2Trace.Q0Step69

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step69 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step69
  inputBox := box69
  outputBox := box70
  tubeBox := ![![⟨(20521394636371 : ℚ) / 72057594037927936, (188517009317969 : ℚ) / 576460752303423488⟩, ⟨(-182639335953887 : ℚ) / 576460752303423488, (-318976704180607 : ℚ) / 1152921504606846976⟩, ⟨(139190981140459 : ℚ) / 1152921504606846976, (194841057518399 : ℚ) / 1152921504606846976⟩], ![⟨(1739921303312211 : ℚ) / 1152921504606846976, (2053756314160577 : ℚ) / 1152921504606846976⟩, ⟨(-579282737560423 : ℚ) / 288230376151711744, (-2001201532844497 : ℚ) / 1152921504606846976⟩, ⟨(299443996583517 : ℚ) / 288230376151711744, (1513214503861645 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step69_accepted : step69.check = true := by
  apply step69.check_of_parts ABCFlow.Leg2Trace.Q0.step69_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0
