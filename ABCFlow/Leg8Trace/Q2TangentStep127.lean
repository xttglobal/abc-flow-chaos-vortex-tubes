/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState128
import ABCFlow.Leg8Data.Q2TangentState127
import ABCFlow.Leg8Trace.Q2Step127

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step127 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step127
  inputBox := box127
  outputBox := box128
  tubeBox := ![![⟨(642390586018003 : ℚ) / 1152921504606846976, (659937480069015 : ℚ) / 1152921504606846976⟩, ⟨(248649616104347 : ℚ) / 576460752303423488, (16015861617823 : ℚ) / 36028797018963968⟩, ⟨(-185080692015497 : ℚ) / 288230376151711744, (-360835914661169 : ℚ) / 576460752303423488⟩], ![⟨(2644718070533445 : ℚ) / 1152921504606846976, (1374776734738633 : ℚ) / 576460752303423488⟩, ⟨(2147989029493013 : ℚ) / 1152921504606846976, (1118696145762457 : ℚ) / 576460752303423488⟩, ⟨(-387417193438901 : ℚ) / 144115188075855872, (-2986384250387727 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step127_accepted : step127.check = true := by
  apply step127.check_of_parts ABCFlow.Leg8Trace.Q2.step127_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2
