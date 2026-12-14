/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState149
import ABCFlow.Leg6Data.Q3TangentState148
import ABCFlow.Leg6Trace.Q3Step148

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step148 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step148
  inputBox := box148
  outputBox := box149
  tubeBox := ![![⟨(-18970335985139 : ℚ) / 576460752303423488, (5679356850719 : ℚ) / 1152921504606846976⟩, ⟨(410140949218319 : ℚ) / 576460752303423488, (235331907020569 : ℚ) / 288230376151711744⟩, ⟨(913849551934247 : ℚ) / 1152921504606846976, (257591807024867 : ℚ) / 288230376151711744⟩], ![⟨(-183074349115129 : ℚ) / 1152921504606846976, (-19437074414541 : ℚ) / 288230376151711744⟩, ⟨(-1246083372625835 : ℚ) / 576460752303423488, (-2168349691750175 : ℚ) / 1152921504606846976⟩, ⟨(-578226905584687 : ℚ) / 288230376151711744, (-988829132507591 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step148_accepted : step148.check = true := by
  apply step148.check_of_parts ABCFlow.Leg6Trace.Q3.step148_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
