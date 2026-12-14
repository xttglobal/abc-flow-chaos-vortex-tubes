/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState99
import ABCFlow.Leg6Data.Q2TangentState98
import ABCFlow.Leg6Trace.Q2Step98

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step98 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step98
  inputBox := box98
  outputBox := box99
  tubeBox := ![![⟨(-10884782527749 : ℚ) / 288230376151711744, (-37744970893597 : ℚ) / 1152921504606846976⟩, ⟨(-22375534775481 : ℚ) / 576460752303423488, (-9885476947465 : ℚ) / 288230376151711744⟩, ⟨(-22231230522455 : ℚ) / 288230376151711744, (-21560610760223 : ℚ) / 288230376151711744⟩], ![⟨(134837681071365 : ℚ) / 1152921504606846976, (161103052578307 : ℚ) / 1152921504606846976⟩, ⟨(-541060272009975 : ℚ) / 576460752303423488, (-269288457876973 : ℚ) / 288230376151711744⟩, ⟨(-222513472569539 : ℚ) / 288230376151711744, (-855388411661355 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step98_accepted : step98.check = true := by
  apply step98.check_of_parts ABCFlow.Leg6Trace.Q2.step98_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
