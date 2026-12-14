/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState120
import ABCFlow.Leg6Data.Q2TangentState119
import ABCFlow.Leg6Trace.Q2Step119

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step119 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step119
  inputBox := box119
  outputBox := box120
  tubeBox := ![![⟨(-907274532021219 : ℚ) / 1152921504606846976, (-408456320208371 : ℚ) / 576460752303423488⟩, ⟨(684022375863057 : ℚ) / 1152921504606846976, (96893502386495 : ℚ) / 144115188075855872⟩, ⟨(-86755351498929 : ℚ) / 144115188075855872, (-78273667668659 : ℚ) / 144115188075855872⟩], ![⟨(1802029074118555 : ℚ) / 576460752303423488, (4026029234168519 : ℚ) / 1152921504606846976⟩, ⟨(-4200129937116399 : ℚ) / 1152921504606846976, (-1891063915183945 : ℚ) / 576460752303423488⟩, ⟨(345309602417777 : ℚ) / 144115188075855872, (1584171020273313 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step119_accepted : step119.check = true := by
  apply step119.check_of_parts ABCFlow.Leg6Trace.Q2.step119_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
