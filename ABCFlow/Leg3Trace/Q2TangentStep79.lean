/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState80
import ABCFlow.Leg3Data.Q2TangentState79
import ABCFlow.Leg3Trace.Q2Step79

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step79 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step79
  inputBox := box79
  outputBox := box80
  tubeBox := ![![⟨(60128432248393 : ℚ) / 576460752303423488, (65874955753807 : ℚ) / 576460752303423488⟩, ⟨(-101223875956823 : ℚ) / 576460752303423488, (-192035211817157 : ℚ) / 1152921504606846976⟩, ⟨(-199279493034099 : ℚ) / 1152921504606846976, (-169935411382989 : ℚ) / 1152921504606846976⟩], ![⟨(232389217355533 : ℚ) / 576460752303423488, (270431921558705 : ℚ) / 576460752303423488⟩, ⟨(-1016008232705383 : ℚ) / 1152921504606846976, (-995833077743061 : ℚ) / 1152921504606846976⟩, ⟨(-592242462772997 : ℚ) / 1152921504606846976, (-447587282933183 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step79_accepted : step79.check = true := by
  apply step79.check_of_parts ABCFlow.Leg3Trace.Q2.step79_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2
