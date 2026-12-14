/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q2TangentState38
import ABCFlow.Leg4Data.Q2TangentState37
import ABCFlow.Leg4Trace.Q2Step37

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q2

def step37 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q2.step37
  inputBox := box37
  outputBox := box38
  tubeBox := ![![⟨(9871231334693 : ℚ) / 576460752303423488, (2864567910955 : ℚ) / 144115188075855872⟩, ⟨(-11859329380195 : ℚ) / 1152921504606846976, (-9724670010033 : ℚ) / 1152921504606846976⟩, ⟨(6895508351421 : ℚ) / 576460752303423488, (1983449811691 : ℚ) / 144115188075855872⟩], ![⟨(80954605905315 : ℚ) / 1152921504606846976, (98966100983893 : ℚ) / 1152921504606846976⟩, ⟨(-786734417722883 : ℚ) / 1152921504606846976, (-784909725831981 : ℚ) / 1152921504606846976⟩, ⟨(-649706104518425 : ℚ) / 1152921504606846976, (-625040961180551 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step37_accepted : step37.check = true := by
  apply step37.check_of_parts ABCFlow.Leg4Trace.Q2.step37_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q2
