/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState54
import ABCFlow.Leg3Data.Q3TangentState53
import ABCFlow.Leg3Trace.Q3Step53

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step53 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step53
  inputBox := box53
  outputBox := box54
  tubeBox := ![![⟨(125519790957397 : ℚ) / 576460752303423488, (72921819817947 : ℚ) / 288230376151711744⟩, ⟨(-7452073291511 : ℚ) / 36028797018963968, (-201238319460605 : ℚ) / 1152921504606846976⟩, ⟨(93875741415685 : ℚ) / 576460752303423488, (110002636396505 : ℚ) / 576460752303423488⟩], ![⟨(771579161781497 : ℚ) / 576460752303423488, (1803574965969893 : ℚ) / 1152921504606846976⟩, ⟨(-1930063602486485 : ℚ) / 1152921504606846976, (-425554275238921 : ℚ) / 288230376151711744⟩, ⟨(920413256658599 : ℚ) / 1152921504606846976, (1168760370132111 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step53_accepted : step53.check = true := by
  apply step53.check_of_parts ABCFlow.Leg3Trace.Q3.step53_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3
