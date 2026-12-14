/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState63
import ABCFlow.Leg7Data.Q2TangentState62
import ABCFlow.Leg7Trace.Q2Step62

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step62 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step62
  inputBox := box62
  outputBox := box63
  tubeBox := ![![⟨(381531310190887 : ℚ) / 576460752303423488, (800602272849301 : ℚ) / 1152921504606846976⟩, ⟨(-186038210510737 : ℚ) / 288230376151711744, (-350056129519181 : ℚ) / 576460752303423488⟩, ⟨(585912155380983 : ℚ) / 1152921504606846976, (613658553355411 : ℚ) / 1152921504606846976⟩], ![⟨(255334669504083 : ℚ) / 72057594037927936, (4293805582621095 : ℚ) / 1152921504606846976⟩, ⟨(-1113450054048087 : ℚ) / 288230376151711744, (-4214783716175141 : ℚ) / 1152921504606846976⟩, ⟨(3307609551207169 : ℚ) / 1152921504606846976, (3520133729054205 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step62_accepted : step62.check = true := by
  apply step62.check_of_parts ABCFlow.Leg7Trace.Q2.step62_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2
