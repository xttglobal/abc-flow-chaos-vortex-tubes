/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState50
import ABCFlow.Leg6Data.Q3TangentState49
import ABCFlow.Leg6Trace.Q3Step49

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step49 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step49
  inputBox := box49
  outputBox := box50
  tubeBox := ![![⟨(-621452952359 : ℚ) / 1152921504606846976, (2483979240503 : ℚ) / 1152921504606846976⟩, ⟨(-7650579407095 : ℚ) / 288230376151711744, (-1754459796227 : ℚ) / 72057594037927936⟩, ⟨(20365973757539 : ℚ) / 1152921504606846976, (11524506587839 : ℚ) / 576460752303423488⟩], ![⟨(47637393271625 : ℚ) / 576460752303423488, (60881280044651 : ℚ) / 576460752303423488⟩, ⟨(-38455082531635 : ℚ) / 288230376151711744, (-52387376014071 : ℚ) / 576460752303423488⟩, ⟨(121982764641213 : ℚ) / 288230376151711744, (491468050512233 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step49_accepted : step49.check = true := by
  apply step49.check_of_parts ABCFlow.Leg6Trace.Q3.step49_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
