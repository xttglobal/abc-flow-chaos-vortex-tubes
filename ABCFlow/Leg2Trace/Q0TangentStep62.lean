/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState63
import ABCFlow.Leg2Data.Q0TangentState62
import ABCFlow.Leg2Trace.Q0Step62

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step62 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step62
  inputBox := box62
  outputBox := box63
  tubeBox := ![![⟨(9901438103031 : ℚ) / 18014398509481984, (645429082977071 : ℚ) / 1152921504606846976⟩, ⟨(-37907979574309 : ℚ) / 72057594037927936, (-73704347142471 : ℚ) / 144115188075855872⟩, ⟨(477708931502875 : ℚ) / 1152921504606846976, (246541194694263 : ℚ) / 576460752303423488⟩], ![⟨(3689017929434323 : ℚ) / 1152921504606846976, (3781541052142199 : ℚ) / 1152921504606846976⟩, ⟨(-3953885788579847 : ℚ) / 1152921504606846976, (-1930537442596705 : ℚ) / 576460752303423488⟩, ⟨(3036174161015249 : ℚ) / 1152921504606846976, (3113773484915077 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step62_accepted : step62.check = true := by
  apply step62.check_of_parts ABCFlow.Leg2Trace.Q0.step62_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0
