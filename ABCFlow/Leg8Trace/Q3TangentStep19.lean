/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState20
import ABCFlow.Leg8Data.Q3TangentState19
import ABCFlow.Leg8Trace.Q3Step19

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step19 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step19
  inputBox := box19
  outputBox := box20
  tubeBox := ![![⟨(292125557383 : ℚ) / 144115188075855872, (2657524605573 : ℚ) / 1152921504606846976⟩, ⟨(-384892375155 : ℚ) / 1152921504606846976, (-338203351369 : ℚ) / 1152921504606846976⟩, ⟨(644069214203 : ℚ) / 288230376151711744, (2823396636827 : ℚ) / 1152921504606846976⟩], ![⟨(-21225668584319 : ℚ) / 288230376151711744, (-71950412066591 : ℚ) / 1152921504606846976⟩, ⟨(-515092295241337 : ℚ) / 1152921504606846976, (-243543605078481 : ℚ) / 576460752303423488⟩, ⟨(-240632602888511 : ℚ) / 576460752303423488, (-226933234288369 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step19_accepted : step19.check = true := by
  apply step19.check_of_parts ABCFlow.Leg8Trace.Q3.step19_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3
