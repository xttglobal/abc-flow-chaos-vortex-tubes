/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState50
import ABCFlow.Leg7Data.Q1TangentState49
import ABCFlow.Leg7Trace.Q1Step49

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step49 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step49
  inputBox := box49
  outputBox := box50
  tubeBox := ![![⟨(73893915673563 : ℚ) / 576460752303423488, (173302011449919 : ℚ) / 1152921504606846976⟩, ⟨(-127574236229253 : ℚ) / 1152921504606846976, (-26570498298427 : ℚ) / 288230376151711744⟩, ⟨(104918551672639 : ℚ) / 1152921504606846976, (62145284517525 : ℚ) / 576460752303423488⟩], ![⟨(759844799918631 : ℚ) / 1152921504606846976, (898902907172379 : ℚ) / 1152921504606846976⟩, ⟨(-1238757676741935 : ℚ) / 1152921504606846976, (-142941944174059 : ℚ) / 144115188075855872⟩, ⟨(67337527696703 : ℚ) / 1152921504606846976, (105698306862945 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step49_accepted : step49.check = true := by
  apply step49.check_of_parts ABCFlow.Leg7Trace.Q1.step49_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1
