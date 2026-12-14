/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState28
import ABCFlow.Leg4Data.Q2TangentState27
import ABCFlow.Leg4Trace.Q2Step27

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step27 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step27
  inputBox := box27
  outputBox := box28
  tubeBox := ![![⟨(4927081649319 : ℚ) / 1152921504606846976, (43866335371 : ℚ) / 9007199254740992⟩, ⟨(-328981414995 : ℚ) / 288230376151711744, (-1017790029143 : ℚ) / 1152921504606846976⟩, ⟨(2135119333199 : ℚ) / 576460752303423488, (4733909874687 : ℚ) / 1152921504606846976⟩], ![⟨(-2092524984695 : ℚ) / 144115188075855872, (-4804988635645 : ℚ) / 576460752303423488⟩, ⟨(-177874493527279 : ℚ) / 288230376151711744, (-689297685282401 : ℚ) / 1152921504606846976⟩, ⟨(-332520004539327 : ℚ) / 576460752303423488, (-645559716626073 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step27_accepted : step27.check = true := by
  apply step27.check_of_parts ABCFlow.Leg4Trace.Q2.step27_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2
