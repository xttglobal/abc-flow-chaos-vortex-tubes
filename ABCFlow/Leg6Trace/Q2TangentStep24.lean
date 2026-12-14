/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState25
import ABCFlow.Leg6Data.Q2TangentState24
import ABCFlow.Leg6Trace.Q2Step24

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step24 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step24
  inputBox := box24
  outputBox := box25
  tubeBox := ![![⟨(-6178028000331 : ℚ) / 576460752303423488, (-10223712056031 : ℚ) / 1152921504606846976⟩, ⟨(-17464567106775 : ℚ) / 576460752303423488, (-8177945301631 : ℚ) / 288230376151711744⟩, ⟨(-12839001225745 : ℚ) / 1152921504606846976, (-10645550233193 : ℚ) / 1152921504606846976⟩], ![⟨(-36075800228097 : ℚ) / 144115188075855872, (-134044038228787 : ℚ) / 576460752303423488⟩, ⟨(88540426426707 : ℚ) / 144115188075855872, (400864630613509 : ℚ) / 576460752303423488⟩, ⟨(226177297410001 : ℚ) / 288230376151711744, (504240147726425 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step24_accepted : step24.check = true := by
  apply step24.check_of_parts ABCFlow.Leg6Trace.Q2.step24_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
