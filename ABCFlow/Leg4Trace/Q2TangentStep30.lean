/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState31
import ABCFlow.Leg4Data.Q2TangentState30
import ABCFlow.Leg4Trace.Q2Step30

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step30 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step30
  inputBox := box30
  outputBox := box31
  tubeBox := ![![⟨(3662899796997 : ℚ) / 576460752303423488, (8396122512645 : ℚ) / 1152921504606846976⟩, ⟨(-2716034459993 : ℚ) / 1152921504606846976, (-1073906062795 : ℚ) / 576460752303423488⟩, ⟨(5854449754957 : ℚ) / 1152921504606846976, (6541725921071 : ℚ) / 1152921504606846976⟩], ![⟨(299252867815 : ℚ) / 72057594037927936, (6393867891177 : ℚ) / 576460752303423488⟩, ⟨(-758148377760375 : ℚ) / 1152921504606846976, (-742146743477139 : ℚ) / 1152921504606846976⟩, ⟨(-697136868822315 : ℚ) / 1152921504606846976, (-686048981916067 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step30_accepted : step30.check = true := by
  apply step30.check_of_parts ABCFlow.Leg4Trace.Q2.step30_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2
