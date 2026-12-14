/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState44
import ABCFlow.Leg8Data.Q3TangentState43
import ABCFlow.Leg8Trace.Q3Step43

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step43 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step43
  inputBox := box43
  outputBox := box44
  tubeBox := ![![⟨(63643397444819 : ℚ) / 1152921504606846976, (37217172714979 : ℚ) / 576460752303423488⟩, ⟨(-24012784469065 : ℚ) / 576460752303423488, (-4976763504841 : ℚ) / 144115188075855872⟩, ⟨(43649993846759 : ℚ) / 1152921504606846976, (12828054404429 : ℚ) / 288230376151711744⟩], ![⟨(301331454310109 : ℚ) / 1152921504606846976, (357849238579527 : ℚ) / 1152921504606846976⟩, ⟨(-433351434283213 : ℚ) / 576460752303423488, (-845161561068391 : ℚ) / 1152921504606846976⟩, ⟨(-387572383926425 : ℚ) / 1152921504606846976, (-79755453710031 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step43_accepted : step43.check = true := by
  apply step43.check_of_parts ABCFlow.Leg8Trace.Q3.step43_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3
