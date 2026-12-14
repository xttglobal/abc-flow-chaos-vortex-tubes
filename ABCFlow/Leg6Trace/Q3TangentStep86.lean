/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState87
import ABCFlow.Leg6Data.Q3TangentState86
import ABCFlow.Leg6Trace.Q3Step86

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step86 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step86
  inputBox := box86
  outputBox := box87
  tubeBox := ![![⟨(-7473576618787 : ℚ) / 576460752303423488, (-14365535033751 : ℚ) / 1152921504606846976⟩, ⟨(-60122505385603 : ℚ) / 1152921504606846976, (-59668089348899 : ℚ) / 1152921504606846976⟩, ⟨(-58621115368805 : ℚ) / 1152921504606846976, (-54681247705833 : ℚ) / 1152921504606846976⟩], ![⟨(-33814588168489 : ℚ) / 1152921504606846976, (-18426747563217 : ℚ) / 1152921504606846976⟩, ⟨(-117271446226453 : ℚ) / 144115188075855872, (-457312306075217 : ℚ) / 576460752303423488⟩, ⟨(-407394270765377 : ℚ) / 576460752303423488, (-384804424507643 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step86_accepted : step86.check = true := by
  apply step86.check_of_parts ABCFlow.Leg6Trace.Q3.step86_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
