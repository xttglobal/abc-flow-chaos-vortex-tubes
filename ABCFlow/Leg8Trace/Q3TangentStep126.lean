/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState127
import ABCFlow.Leg8Data.Q3TangentState126
import ABCFlow.Leg8Trace.Q3Step126

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step126 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step126
  inputBox := box126
  outputBox := box127
  tubeBox := ![![⟨(583342458743379 : ℚ) / 1152921504606846976, (655931510196787 : ℚ) / 1152921504606846976⟩, ⟨(220036944770535 : ℚ) / 576460752303423488, (254334908255375 : ℚ) / 576460752303423488⟩, ⟨(-736701853200871 : ℚ) / 1152921504606846976, (-664988691835025 : ℚ) / 1152921504606846976⟩], ![⟨(1203940598817865 : ℚ) / 576460752303423488, (171350490440259 : ℚ) / 72057594037927936⟩, ⟨(958453083912525 : ℚ) / 576460752303423488, (557051128130173 : ℚ) / 288230376151711744⟩, ⟨(-3093421967030355 : ℚ) / 1152921504606846976, (-1375645880694947 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step126_accepted : step126.check = true := by
  apply step126.check_of_parts ABCFlow.Leg8Trace.Q3.step126_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3
