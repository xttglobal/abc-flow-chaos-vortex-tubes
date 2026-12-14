/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState8
import ABCFlow.Leg4Data.Q2TangentState7
import ABCFlow.Leg4Trace.Q2Step7

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step7 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step7
  inputBox := box7
  outputBox := box8
  tubeBox := ![![⟨(-150633242205 : ℚ) / 576460752303423488, (-163715417321 : ℚ) / 1152921504606846976⟩, ⟨(-1514104098015 : ℚ) / 1152921504606846976, (-1403925199307 : ℚ) / 1152921504606846976⟩, ⟨(972816410883 : ℚ) / 1152921504606846976, (521845270557 : ℚ) / 576460752303423488⟩], ![⟨(-333229254761513 : ℚ) / 1152921504606846976, (-310801880567831 : ℚ) / 1152921504606846976⟩, ⟨(-177506442017917 : ℚ) / 1152921504606846976, (-17146233879949 : ℚ) / 144115188075855872⟩, ⟨(-147355497702189 : ℚ) / 1152921504606846976, (-60264614666759 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step7_accepted : step7.check = true := by
  apply step7.check_of_parts ABCFlow.Leg4Trace.Q2.step7_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2
