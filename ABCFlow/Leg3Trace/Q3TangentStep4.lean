/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState5
import ABCFlow.Leg3Data.Q3TangentState4
import ABCFlow.Leg3Trace.Q3Step4

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step4 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step4
  inputBox := box4
  outputBox := box5
  tubeBox := ![![⟨(-601558821099 : ℚ) / 1152921504606846976, (-133215826503 : ℚ) / 288230376151711744⟩, ⟨(-878497295947 : ℚ) / 576460752303423488, (-215640198485 : ℚ) / 144115188075855872⟩, ⟨(361020129599 : ℚ) / 576460752303423488, (6901968325 : ℚ) / 9007199254740992⟩], ![⟨(-186771385892503 : ℚ) / 576460752303423488, (-182464079606731 : ℚ) / 576460752303423488⟩, ⟨(-14323420246619 : ℚ) / 288230376151711744, (-9057829982991 : ℚ) / 1152921504606846976⟩, ⟨(-74031158624591 : ℚ) / 1152921504606846976, (-13816528305765 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step4_accepted : step4.check = true := by
  apply step4.check_of_parts ABCFlow.Leg3Trace.Q3.step4_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3
