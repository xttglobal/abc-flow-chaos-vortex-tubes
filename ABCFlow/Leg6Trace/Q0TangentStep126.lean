/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState127
import ABCFlow.Leg6Data.Q0TangentState126
import ABCFlow.Leg6Trace.Q0Step126

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step126 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step126
  inputBox := box126
  outputBox := box127
  tubeBox := ![![⟨(-453234725319413 : ℚ) / 576460752303423488, (-824974058686251 : ℚ) / 1152921504606846976⟩, ⟨(765015411045393 : ℚ) / 1152921504606846976, (418663962278539 : ℚ) / 576460752303423488⟩, ⟨(-77355378010017 : ℚ) / 144115188075855872, (-132552512396117 : ℚ) / 288230376151711744⟩], ![⟨(3456723103470551 : ℚ) / 1152921504606846976, (3876869403894165 : ℚ) / 1152921504606846976⟩, ⟨(-4266717110275619 : ℚ) / 1152921504606846976, (-3866363322788757 : ℚ) / 1152921504606846976⟩, ⟨(2888062181966629 : ℚ) / 1152921504606846976, (813492833942255 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step126_accepted : step126.check = true := by
  apply step126.check_of_parts ABCFlow.Leg6Trace.Q0.step126_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
