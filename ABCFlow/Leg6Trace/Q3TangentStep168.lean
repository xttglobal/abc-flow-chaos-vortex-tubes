/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState169
import ABCFlow.Leg6Data.Q3TangentState168
import ABCFlow.Leg6Trace.Q3Step168

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step168 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step168
  inputBox := box168
  outputBox := box169
  tubeBox := ![![⟨(3822108698379 : ℚ) / 144115188075855872, (71018975525287 : ℚ) / 1152921504606846976⟩, ⟨(325958597897679 : ℚ) / 576460752303423488, (383166142007099 : ℚ) / 576460752303423488⟩, ⟨(723149601306051 : ℚ) / 1152921504606846976, (13159004794135 : ℚ) / 18014398509481984⟩], ![⟨(46604003422725 : ℚ) / 1152921504606846976, (79266980657749 : ℚ) / 576460752303423488⟩, ⟨(-1996798694401541 : ℚ) / 1152921504606846976, (-419137666381541 : ℚ) / 288230376151711744⟩, ⟨(-251289269297919 : ℚ) / 144115188075855872, (-423437074793257 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step168_accepted : step168.check = true := by
  apply step168.check_of_parts ABCFlow.Leg6Trace.Q3.step168_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
