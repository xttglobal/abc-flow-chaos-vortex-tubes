/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState14
import ABCFlow.Leg6Data.Q3TangentState13
import ABCFlow.Leg6Trace.Q3Step13

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step13 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step13
  inputBox := box13
  outputBox := box14
  tubeBox := ![![⟨(-17195655147531 : ℚ) / 1152921504606846976, (-16683801892739 : ℚ) / 1152921504606846976⟩, ⟨(-4236817228171 : ℚ) / 288230376151711744, (-7889338838967 : ℚ) / 576460752303423488⟩, ⟨(676923866355 : ℚ) / 1152921504606846976, (977998113315 : ℚ) / 1152921504606846976⟩], ![⟨(-1354977198159 : ℚ) / 18014398509481984, (-74529548668675 : ℚ) / 1152921504606846976⟩, ⟨(179884687883059 : ℚ) / 1152921504606846976, (199055148187179 : ℚ) / 1152921504606846976⟩, ⟨(226332842709695 : ℚ) / 1152921504606846976, (257653436695119 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step13_accepted : step13.check = true := by
  apply step13.check_of_parts ABCFlow.Leg6Trace.Q3.step13_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
