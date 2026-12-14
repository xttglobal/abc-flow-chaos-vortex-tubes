/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState146
import ABCFlow.Leg6Data.Q3TangentState145
import ABCFlow.Leg6Trace.Q3Step145

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step145 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step145
  inputBox := box145
  outputBox := box146
  tubeBox := ![![⟨(-133873494512385 : ℚ) / 1152921504606846976, (-52060460463453 : ℚ) / 576460752303423488⟩, ⟨(559956009861237 : ℚ) / 1152921504606846976, (318759552039339 : ℚ) / 576460752303423488⟩, ⟨(40639609237181 : ℚ) / 72057594037927936, (732786415086139 : ℚ) / 1152921504606846976⟩], ![⟨(80905965927447 : ℚ) / 1152921504606846976, (84609212478849 : ℚ) / 576460752303423488⟩, ⟨(-889130771529593 : ℚ) / 576460752303423488, (-394667787567129 : ℚ) / 288230376151711744⟩, ⟨(-386191492585067 : ℚ) / 288230376151711744, (-325205308300289 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step145_accepted : step145.check = true := by
  apply step145.check_of_parts ABCFlow.Leg6Trace.Q3.step145_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
