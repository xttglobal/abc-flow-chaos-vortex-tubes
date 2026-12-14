/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3TangentState73
import ABCFlow.Leg7Data.Q3TangentState72
import ABCFlow.Leg7Trace.Q3Step72

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def step72 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q3.step72
  inputBox := box72
  outputBox := box73
  tubeBox := ![![⟨(322334134679513 : ℚ) / 1152921504606846976, (370620871060565 : ℚ) / 1152921504606846976⟩, ⟨(-363168659825229 : ℚ) / 1152921504606846976, (-159087298288413 : ℚ) / 576460752303423488⟩, ⟨(66745912549105 : ℚ) / 1152921504606846976, (31710626417579 : ℚ) / 288230376151711744⟩], ![⟨(745458999067729 : ℚ) / 576460752303423488, (1777689535551817 : ℚ) / 1152921504606846976⟩, ⟨(-2070591507413029 : ℚ) / 1152921504606846976, (-1782778825130885 : ℚ) / 1152921504606846976⟩, ⟨(811398764438181 : ℚ) / 1152921504606846976, (1119726642050409 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step72_accepted : step72.check = true := by
  apply step72.check_of_parts ABCFlow.Leg7Trace.Q3.step72_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q3
