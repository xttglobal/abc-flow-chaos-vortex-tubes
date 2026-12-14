/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState30
import ABCFlow.Leg6Data.Q2TangentState29
import ABCFlow.Leg6Trace.Q2Step29

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step29 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step29
  inputBox := box29
  outputBox := box30
  tubeBox := ![![⟨(824156129811 : ℚ) / 1152921504606846976, (3872550739905 : ℚ) / 1152921504606846976⟩, ⟨(-21449647160389 : ℚ) / 576460752303423488, (-41650270478333 : ℚ) / 1152921504606846976⟩, ⟨(-9994119405161 : ℚ) / 576460752303423488, (-18987103096529 : ℚ) / 1152921504606846976⟩], ![⟨(-296604804852939 : ℚ) / 1152921504606846976, (-275427188705899 : ℚ) / 1152921504606846976⟩, ⟨(274052688852057 : ℚ) / 288230376151711744, (1152295083613769 : ℚ) / 1152921504606846976⟩, ⟨(1319758220520649 : ℚ) / 1152921504606846976, (1376604495225303 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step29_accepted : step29.check = true := by
  apply step29.check_of_parts ABCFlow.Leg6Trace.Q2.step29_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
