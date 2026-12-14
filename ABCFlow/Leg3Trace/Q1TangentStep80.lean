/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState81
import ABCFlow.Leg3Data.Q1TangentState80
import ABCFlow.Leg3Trace.Q1Step80

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step80 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step80
  inputBox := box80
  outputBox := box81
  tubeBox := ![![⟨(110190240526047 : ℚ) / 1152921504606846976, (60508946472187 : ℚ) / 576460752303423488⟩, ⟨(-108454088087891 : ℚ) / 576460752303423488, (-201924433527497 : ℚ) / 1152921504606846976⟩, ⟨(-229255229910835 : ℚ) / 1152921504606846976, (-24870081189149 : ℚ) / 144115188075855872⟩], ![⟨(405015362691113 : ℚ) / 1152921504606846976, (473403490865727 : ℚ) / 1152921504606846976⟩, ⟨(-1047782063442255 : ℚ) / 1152921504606846976, (-251270051437851 : ℚ) / 288230376151711744⟩, ⟨(-726172295122257 : ℚ) / 1152921504606846976, (-291415247528727 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step80_accepted : step80.check = true := by
  apply step80.check_of_parts ABCFlow.Leg3Trace.Q1.step80_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1
