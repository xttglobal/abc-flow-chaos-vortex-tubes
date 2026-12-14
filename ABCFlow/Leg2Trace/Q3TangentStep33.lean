/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState34
import ABCFlow.Leg2Data.Q3TangentState33
import ABCFlow.Leg2Trace.Q3Step33

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step33 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step33
  inputBox := box33
  outputBox := box34
  tubeBox := ![![⟨(12634447457679 : ℚ) / 1152921504606846976, (3640690155929 : ℚ) / 288230376151711744⟩, ⟨(-5990829128821 : ℚ) / 1152921504606846976, (-2414300500065 : ℚ) / 576460752303423488⟩, ⟨(9404962170649 : ℚ) / 1152921504606846976, (10624386766465 : ℚ) / 1152921504606846976⟩], ![⟨(10769896007253 : ℚ) / 288230376151711744, (6970117865183 : ℚ) / 144115188075855872⟩, ⟨(-790644433132979 : ℚ) / 1152921504606846976, (-780706455374327 : ℚ) / 1152921504606846976⟩, ⟨(-344673607706015 : ℚ) / 576460752303423488, (-341234815079871 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step33_accepted : step33.check = true := by
  apply step33.check_of_parts ABCFlow.Leg2Trace.Q3.step33_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3
