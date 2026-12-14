/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState128
import ABCFlow.Leg3Data.Q0TangentState127
import ABCFlow.Leg3Trace.Q0Step127

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step127 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step127
  inputBox := box127
  outputBox := box128
  tubeBox := ![![⟨(265989160885553 : ℚ) / 576460752303423488, (68043958923143 : ℚ) / 144115188075855872⟩, ⟨(206215016222361 : ℚ) / 576460752303423488, (211605327693987 : ℚ) / 576460752303423488⟩, ⟨(-76365260106817 : ℚ) / 144115188075855872, (-597834304506969 : ℚ) / 1152921504606846976⟩], ![⟨(325342155497121 : ℚ) / 144115188075855872, (673388646556673 : ℚ) / 288230376151711744⟩, ⟨(1058352556439835 : ℚ) / 576460752303423488, (2194164287336041 : ℚ) / 1152921504606846976⟩, ⟨(-3038279046712543 : ℚ) / 1152921504606846976, (-91889775565965 : ℚ) / 36028797018963968⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step127_accepted : step127.check = true := by
  apply step127.check_of_parts ABCFlow.Leg3Trace.Q0.step127_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0
