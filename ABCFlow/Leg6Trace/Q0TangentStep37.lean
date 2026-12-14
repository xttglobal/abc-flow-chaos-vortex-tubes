/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState38
import ABCFlow.Leg6Data.Q0TangentState37
import ABCFlow.Leg6Trace.Q0Step37

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step37 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step37
  inputBox := box37
  outputBox := box38
  tubeBox := ![![⟨(15783910509799 : ℚ) / 1152921504606846976, (8209216993513 : ℚ) / 576460752303423488⟩, ⟨(-30967890699207 : ℚ) / 1152921504606846976, (-7185264852727 : ℚ) / 288230376151711744⟩, ⟨(-2094917171585 : ℚ) / 576460752303423488, (-701206121183 : ℚ) / 576460752303423488⟩], ![⟨(14058150195531 : ℚ) / 576460752303423488, (72352103807559 : ℚ) / 1152921504606846976⟩, ⟨(66520344050709 : ℚ) / 144115188075855872, (316387838940359 : ℚ) / 576460752303423488⟩, ⟨(835854195236311 : ℚ) / 1152921504606846976, (919739264001275 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step37_accepted : step37.check = true := by
  apply step37.check_of_parts ABCFlow.Leg6Trace.Q0.step37_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
