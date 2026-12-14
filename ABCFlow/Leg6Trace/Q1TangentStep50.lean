/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState51
import ABCFlow.Leg6Data.Q1TangentState50
import ABCFlow.Leg6Trace.Q1Step50

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step50 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step50
  inputBox := box50
  outputBox := box51
  tubeBox := ![![⟨(-1051394135685 : ℚ) / 288230376151711744, (-149958095793 : ℚ) / 288230376151711744⟩, ⟨(-16889733616489 : ℚ) / 576460752303423488, (-15297351290323 : ℚ) / 576460752303423488⟩, ⟨(11518189110457 : ℚ) / 576460752303423488, (13063484952051 : ℚ) / 576460752303423488⟩], ![⟨(64026585588825 : ℚ) / 1152921504606846976, (48126115626783 : ℚ) / 576460752303423488⟩, ⟨(-102683347098181 : ℚ) / 576460752303423488, (-76385873930945 : ℚ) / 576460752303423488⟩, ⟨(245574854203055 : ℚ) / 576460752303423488, (250365747116131 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step50_accepted : step50.check = true := by
  apply step50.check_of_parts ABCFlow.Leg6Trace.Q1.step50_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
