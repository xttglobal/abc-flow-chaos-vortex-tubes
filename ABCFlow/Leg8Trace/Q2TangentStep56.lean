/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState57
import ABCFlow.Leg8Data.Q2TangentState56
import ABCFlow.Leg8Trace.Q2Step56

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step56 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step56
  inputBox := box56
  outputBox := box57
  tubeBox := ![![⟨(58681754530617 : ℚ) / 144115188075855872, (533218675021387 : ℚ) / 1152921504606846976⟩, ⟨(-460044725025619 : ℚ) / 1152921504606846976, (-49738765547425 : ℚ) / 144115188075855872⟩, ⟨(179119312651821 : ℚ) / 576460752303423488, (204609202547811 : ℚ) / 576460752303423488⟩], ![⟨(603958696527315 : ℚ) / 288230376151711744, (689072926259959 : ℚ) / 288230376151711744⟩, ⟨(-2821930855829391 : ℚ) / 1152921504606846976, (-1247934012313415 : ℚ) / 576460752303423488⟩, ⟨(1741981917842251 : ℚ) / 1152921504606846976, (64446467323653 : ℚ) / 36028797018963968⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step56_accepted : step56.check = true := by
  apply step56.check_of_parts ABCFlow.Leg8Trace.Q2.step56_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2
