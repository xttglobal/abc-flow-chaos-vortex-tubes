/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState38
import ABCFlow.Leg4Data.Q0TangentState37
import ABCFlow.Leg4Trace.Q0Step37

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step37 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step37
  inputBox := box37
  outputBox := box38
  tubeBox := ![![⟨(2469821449729 : ℚ) / 144115188075855872, (22935841718907 : ℚ) / 1152921504606846976⟩, ⟨(-11875915621643 : ℚ) / 1152921504606846976, (-4869162648297 : ℚ) / 576460752303423488⟩, ⟨(13802671879627 : ℚ) / 1152921504606846976, (7940928165735 : ℚ) / 576460752303423488⟩], ![⟨(80367983551815 : ℚ) / 1152921504606846976, (98290241185711 : ℚ) / 1152921504606846976⟩, ⟨(-392644817246193 : ℚ) / 576460752303423488, (-783377802229259 : ℚ) / 1152921504606846976⟩, ⟨(-324444432152795 : ℚ) / 576460752303423488, (-624245794972515 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step37_accepted : step37.check = true := by
  apply step37.check_of_parts ABCFlow.Leg4Trace.Q0.step37_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0
