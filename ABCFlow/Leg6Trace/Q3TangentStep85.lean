/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState86
import ABCFlow.Leg6Data.Q3TangentState85
import ABCFlow.Leg6Trace.Q3Step85

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step85 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step85
  inputBox := box85
  outputBox := box86
  tubeBox := ![![⟨(-15520654271515 : ℚ) / 1152921504606846976, (-7282520557439 : ℚ) / 576460752303423488⟩, ⟨(-59752697020643 : ℚ) / 1152921504606846976, (-29663882200369 : ℚ) / 576460752303423488⟩, ⟨(-54993252596477 : ℚ) / 1152921504606846976, (-25376494700417 : ℚ) / 576460752303423488⟩], ![⟨(-49004579202923 : ℚ) / 1152921504606846976, (-31633326397025 : ℚ) / 1152921504606846976⟩, ⟨(-229008240545083 : ℚ) / 288230376151711744, (-893227612178159 : ℚ) / 1152921504606846976⟩, ⟨(-387340498014017 : ℚ) / 576460752303423488, (-725267482698807 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step85_accepted : step85.check = true := by
  apply step85.check_of_parts ABCFlow.Leg6Trace.Q3.step85_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
