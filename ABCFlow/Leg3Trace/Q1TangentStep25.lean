/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState26
import ABCFlow.Leg3Data.Q1TangentState25
import ABCFlow.Leg3Trace.Q1Step25

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step25 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step25
  inputBox := box25
  outputBox := box26
  tubeBox := ![![⟨(63354026827 : ℚ) / 18014398509481984, (1151322173071 : ℚ) / 288230376151711744⟩, ⟨(-206582662447 : ℚ) / 288230376151711744, (-158712414587 : ℚ) / 288230376151711744⟩, ⟨(1860531474155 : ℚ) / 576460752303423488, (2055074748265 : ℚ) / 576460752303423488⟩], ![⟨(-27619394112307 : ℚ) / 1152921504606846976, (-4893487828757 : ℚ) / 288230376151711744⟩, ⟨(-670269927433897 : ℚ) / 1152921504606846976, (-322500129955651 : ℚ) / 576460752303423488⟩, ⟨(-625294156282515 : ℚ) / 1152921504606846976, (-301184494884873 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step25_accepted : step25.check = true := by
  apply step25.check_of_parts ABCFlow.Leg3Trace.Q1.step25_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1
