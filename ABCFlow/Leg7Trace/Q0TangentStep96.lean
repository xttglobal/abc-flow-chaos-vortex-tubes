/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState97
import ABCFlow.Leg7Data.Q0TangentState96
import ABCFlow.Leg7Trace.Q0Step96

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step96 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step96
  inputBox := box96
  outputBox := box97
  tubeBox := ![![⟨(-274964081257929 : ℚ) / 1152921504606846976, (-242261193335287 : ℚ) / 1152921504606846976⟩, ⟨(-1371294400839129 : ℚ) / 1152921504606846976, (-80282613760457 : ℚ) / 72057594037927936⟩, ⟨(-708434020876691 : ℚ) / 576460752303423488, (-1326544194419021 : ℚ) / 1152921504606846976⟩], ![⟨(-235114311001125 : ℚ) / 288230376151711744, (-838006747173003 : ℚ) / 1152921504606846976⟩, ⟨(-4848653224845351 : ℚ) / 1152921504606846976, (-4519425794412293 : ℚ) / 1152921504606846976⟩, ⟨(-606344051603987 : ℚ) / 144115188075855872, (-2250006967474987 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step96_accepted : step96.check = true := by
  apply step96.check_of_parts ABCFlow.Leg7Trace.Q0.step96_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0
