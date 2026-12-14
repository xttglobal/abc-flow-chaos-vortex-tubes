/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState97
import ABCFlow.Leg6Data.Q1TangentState96
import ABCFlow.Leg6Trace.Q1Step96

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step96 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step96
  inputBox := box96
  outputBox := box97
  tubeBox := ![![⟨(-258677953329 : ℚ) / 9007199254740992, (-14482470580183 : ℚ) / 576460752303423488⟩, ⟨(-13049767556525 : ℚ) / 288230376151711744, (-48649584506227 : ℚ) / 1152921504606846976⟩, ⟨(-83963756104753 : ℚ) / 1152921504606846976, (-10215105845573 : ℚ) / 144115188075855872⟩], ![⟨(47358663597419 : ℚ) / 576460752303423488, (7148243154989 : ℚ) / 72057594037927936⟩, ⟨(-538841469140673 : ℚ) / 576460752303423488, (-267374015694639 : ℚ) / 288230376151711744⟩, ⟨(-233030701054445 : ℚ) / 288230376151711744, (-456077147029127 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step96_accepted : step96.check = true := by
  apply step96.check_of_parts ABCFlow.Leg6Trace.Q1.step96_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
