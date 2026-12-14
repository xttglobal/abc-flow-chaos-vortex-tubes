/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState14
import ABCFlow.Leg3Data.Q3TangentState13
import ABCFlow.Leg3Trace.Q3Step13

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step13 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step13
  inputBox := box13
  outputBox := box14
  tubeBox := ![![⟨(344396794187 : ℚ) / 576460752303423488, (869821138985 : ℚ) / 1152921504606846976⟩, ⟨(-793567823863 : ℚ) / 1152921504606846976, (-658828116831 : ℚ) / 1152921504606846976⟩, ⟨(1333490090237 : ℚ) / 1152921504606846976, (353544219355 : ℚ) / 288230376151711744⟩], ![⟨(-187601365941089 : ℚ) / 1152921504606846976, (-164126023198743 : ℚ) / 1152921504606846976⟩, ⟨(-351020008803167 : ℚ) / 1152921504606846976, (-324132995256777 : ℚ) / 1152921504606846976⟩, ⟨(-316132577606233 : ℚ) / 1152921504606846976, (-143953743584689 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step13_accepted : step13.check = true := by
  apply step13.check_of_parts ABCFlow.Leg3Trace.Q3.step13_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3
