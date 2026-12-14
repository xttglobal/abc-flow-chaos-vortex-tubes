/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState81
import ABCFlow.Leg6Data.Q3TangentState80
import ABCFlow.Leg6Trace.Q3Step80

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step80 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step80
  inputBox := box80
  outputBox := box81
  tubeBox := ![![⟨(-24926800374147 : ℚ) / 1152921504606846976, (-10671788621101 : ℚ) / 576460752303423488⟩, ⟨(-7703334495849 : ℚ) / 144115188075855872, (-59731161861193 : ℚ) / 1152921504606846976⟩, ⟨(-32165889822749 : ℚ) / 1152921504606846976, (-6431994872595 : ℚ) / 288230376151711744⟩], ![⟨(-41605669280573 : ℚ) / 288230376151711744, (-64797218900767 : ℚ) / 576460752303423488⟩, ⟨(-833848322075533 : ℚ) / 1152921504606846976, (-207090894632749 : ℚ) / 288230376151711744⟩, ⟨(-508370678143213 : ℚ) / 1152921504606846976, (-216971402701893 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step80_accepted : step80.check = true := by
  apply step80.check_of_parts ABCFlow.Leg6Trace.Q3.step80_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
