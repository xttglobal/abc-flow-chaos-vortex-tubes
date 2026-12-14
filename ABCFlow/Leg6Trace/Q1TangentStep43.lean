/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState44
import ABCFlow.Leg6Data.Q1TangentState43
import ABCFlow.Leg6Trace.Q1Step43

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step43 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step43
  inputBox := box43
  outputBox := box44
  tubeBox := ![![⟨(12583975190995 : ℚ) / 1152921504606846976, (13791806493915 : ℚ) / 1152921504606846976⟩, ⟨(-11658617246355 : ℚ) / 576460752303423488, (-2848829659735 : ℚ) / 144115188075855872⟩, ⟨(1089158944397 : ℚ) / 144115188075855872, (5247972206845 : ℚ) / 576460752303423488⟩], ![⟨(170570283691393 : ℚ) / 1152921504606846976, (89899340229869 : ℚ) / 576460752303423488⟩, ⟨(125485235086849 : ℚ) / 1152921504606846976, (183188749158403 : ℚ) / 1152921504606846976⟩, ⟨(275195264051137 : ℚ) / 576460752303423488, (293393236114145 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step43_accepted : step43.check = true := by
  apply step43.check_of_parts ABCFlow.Leg6Trace.Q1.step43_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
