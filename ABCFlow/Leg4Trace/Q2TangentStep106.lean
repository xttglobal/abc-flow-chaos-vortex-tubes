/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState107
import ABCFlow.Leg4Data.Q2TangentState106
import ABCFlow.Leg4Trace.Q2Step106

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step106 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step106
  inputBox := box106
  outputBox := box107
  tubeBox := ![![⟨(-7077956198889 : ℚ) / 72057594037927936, (-83312606973695 : ℚ) / 1152921504606846976⟩, ⟨(-710131885954751 : ℚ) / 1152921504606846976, (-614545414746909 : ℚ) / 1152921504606846976⟩, ⟨(-771046015186521 : ℚ) / 1152921504606846976, (-168148330476801 : ℚ) / 288230376151711744⟩], ![⟨(-148665177460555 : ℚ) / 576460752303423488, (-186140482588499 : ℚ) / 1152921504606846976⟩, ⟨(-2481059815005749 : ℚ) / 1152921504606846976, (-266653226324317 : ℚ) / 144115188075855872⟩, ⟨(-2617268601539899 : ℚ) / 1152921504606846976, (-1132891516909539 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step106_accepted : step106.check = true := by
  apply step106.check_of_parts ABCFlow.Leg4Trace.Q2.step106_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2
