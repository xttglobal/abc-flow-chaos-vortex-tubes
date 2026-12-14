/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState82
import ABCFlow.Leg3Data.Q2TangentState81
import ABCFlow.Leg3Trace.Q2Step81

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step81 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step81
  inputBox := box81
  outputBox := box82
  tubeBox := ![![⟨(12495227629979 : ℚ) / 144115188075855872, (111008907694463 : ℚ) / 1152921504606846976⟩, ⟨(-118161120303685 : ℚ) / 576460752303423488, (-6766880215767 : ℚ) / 36028797018963968⟩, ⟨(-32587441701575 : ℚ) / 144115188075855872, (-114391237597843 : ℚ) / 576460752303423488⟩], ![⟨(88139052876469 : ℚ) / 288230376151711744, (416486812102907 : ℚ) / 1152921504606846976⟩, ⟨(-277743504770437 : ℚ) / 288230376151711744, (-522399155809257 : ℚ) / 576460752303423488⟩, ⟨(-871519842814747 : ℚ) / 1152921504606846976, (-361426984566429 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step81_accepted : step81.check = true := by
  apply step81.check_of_parts ABCFlow.Leg3Trace.Q2.step81_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2
