/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState133
import ABCFlow.Leg6Data.Q3TangentState132
import ABCFlow.Leg6Trace.Q3Step132

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step132 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step132
  inputBox := box132
  outputBox := box133
  tubeBox := ![![⟨(-243299237296447 : ℚ) / 576460752303423488, (-425292057870343 : ℚ) / 1152921504606846976⟩, ⟨(50568565289779 : ℚ) / 144115188075855872, (459245046802185 : ℚ) / 1152921504606846976⟩, ⟨(-59727841561195 : ℚ) / 576460752303423488, (-40419906428001 : ℚ) / 1152921504606846976⟩], ![⟨(740832379426397 : ℚ) / 576460752303423488, (1797372834654341 : ℚ) / 1152921504606846976⟩, ⟨(-2219172507356295 : ℚ) / 1152921504606846976, (-952166149926661 : ℚ) / 576460752303423488⟩, ⟨(904352101312911 : ℚ) / 1152921504606846976, (614676876085449 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step132_accepted : step132.check = true := by
  apply step132.check_of_parts ABCFlow.Leg6Trace.Q3.step132_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
