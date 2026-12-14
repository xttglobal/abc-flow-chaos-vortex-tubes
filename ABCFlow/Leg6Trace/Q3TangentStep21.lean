/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState22
import ABCFlow.Leg6Data.Q3TangentState21
import ABCFlow.Leg6Trace.Q3Step21

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step21 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step21
  inputBox := box21
  outputBox := box22
  tubeBox := ![![⟨(-8277999131589 : ℚ) / 576460752303423488, (-15497164405213 : ℚ) / 1152921504606846976⟩, ⟨(-7163200203013 : ℚ) / 288230376151711744, (-26813198071603 : ℚ) / 1152921504606846976⟩, ⟨(-1700825238173 : ℚ) / 288230376151711744, (-5175451350087 : ℚ) / 1152921504606846976⟩], ![⟨(-57187808618025 : ℚ) / 288230376151711744, (-103635599061571 : ℚ) / 576460752303423488⟩, ⟨(237542042817745 : ℚ) / 576460752303423488, (544423840572221 : ℚ) / 1152921504606846976⟩, ⟨(157922066211685 : ℚ) / 288230376151711744, (715354064333407 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step21_accepted : step21.check = true := by
  apply step21.check_of_parts ABCFlow.Leg6Trace.Q3.step21_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
