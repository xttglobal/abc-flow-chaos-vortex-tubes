/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState4
import ABCFlow.Leg4Data.Q0TangentState3
import ABCFlow.Leg4Trace.Q0Step3

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step3 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step3
  inputBox := box3
  outputBox := box4
  tubeBox := ![![⟨(-305955758917 : ℚ) / 576460752303423488, (-284426089075 : ℚ) / 576460752303423488⟩, ⟨(-1655095527291 : ℚ) / 1152921504606846976, (-798386690825 : ℚ) / 576460752303423488⟩, ⟨(530934004635 : ℚ) / 1152921504606846976, (702854908233 : ℚ) / 1152921504606846976⟩], ![⟨(-377179310472579 : ℚ) / 1152921504606846976, (-46638649789739 : ℚ) / 144115188075855872⟩, ⟨(-9235897650591 : ℚ) / 1152921504606846976, (39372339305599 : ℚ) / 1152921504606846976⟩, ⟨(-27891447142151 : ℚ) / 576460752303423488, (-39599949308457 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step3_accepted : step3.check = true := by
  apply step3.check_of_parts ABCFlow.Leg4Trace.Q0.step3_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0
