/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState50
import ABCFlow.Leg2Data.Q2TangentState49
import ABCFlow.Leg2Trace.Q2Step49

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step49 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step49
  inputBox := box49
  outputBox := box50
  tubeBox := ![![⟨(72190242196897 : ℚ) / 576460752303423488, (42306092668391 : ℚ) / 288230376151711744⟩, ⟨(-63745163048543 : ℚ) / 576460752303423488, (-106331261940217 : ℚ) / 1152921504606846976⟩, ⟨(25977292488237 : ℚ) / 288230376151711744, (30749512818249 : ℚ) / 288230376151711744⟩], ![⟨(823227660138141 : ℚ) / 1152921504606846976, (121574579425949 : ℚ) / 144115188075855872⟩, ⟨(-1240359239022781 : ℚ) / 1152921504606846976, (-1130772192575635 : ℚ) / 1152921504606846976⟩, ⟨(101848962406441 : ℚ) / 576460752303423488, (22181633056131 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step49_accepted : step49.check = true := by
  apply step49.check_of_parts ABCFlow.Leg2Trace.Q2.step49_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2
