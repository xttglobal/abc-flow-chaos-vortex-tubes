/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState24
import ABCFlow.Leg6Data.Q1TangentState23
import ABCFlow.Leg6Trace.Q1Step23

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step23 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step23
  inputBox := box23
  outputBox := box24
  tubeBox := ![![⟨(-14117201148467 : ℚ) / 1152921504606846976, (-6175629006817 : ℚ) / 576460752303423488⟩, ⟨(-16367047380133 : ℚ) / 576460752303423488, (-15306683079227 : ℚ) / 576460752303423488⟩, ⟨(-5339032013385 : ℚ) / 576460752303423488, (-1077279843433 : ℚ) / 144115188075855872⟩], ![⟨(-135246227280707 : ℚ) / 576460752303423488, (-248953901178263 : ℚ) / 1152921504606846976⟩, ⟨(155560078756975 : ℚ) / 288230376151711744, (709265524256087 : ℚ) / 1152921504606846976⟩, ⟨(12602957952295 : ℚ) / 18014398509481984, (905876846536815 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step23_accepted : step23.check = true := by
  apply step23.check_of_parts ABCFlow.Leg6Trace.Q1.step23_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
