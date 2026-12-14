/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState79
import ABCFlow.Leg2Data.Q2TangentState78
import ABCFlow.Leg2Trace.Q2Step78

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step78 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step78
  inputBox := box78
  outputBox := box79
  tubeBox := ![![⟨(136673230252775 : ℚ) / 1152921504606846976, (149966381432939 : ℚ) / 1152921504606846976⟩, ⟨(-25603374133299 : ℚ) / 144115188075855872, (-98923669261357 : ℚ) / 576460752303423488⟩, ⟨(-184274801976865 : ℚ) / 1152921504606846976, (-153436415825895 : ℚ) / 1152921504606846976⟩], ![⟨(520790246890857 : ℚ) / 1152921504606846976, (606307862607815 : ℚ) / 1152921504606846976⟩, ⟨(-513627865908569 : ℚ) / 576460752303423488, (-495255229681233 : ℚ) / 576460752303423488⟩, ⟨(-7444122024143 : ℚ) / 18014398509481984, (-163620216092013 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step78_accepted : step78.check = true := by
  apply step78.check_of_parts ABCFlow.Leg2Trace.Q2.step78_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2
