/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3TangentState124
import ABCFlow.Leg4Data.Q3TangentState123
import ABCFlow.Leg4Trace.Q3Step123

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def step123 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q3.step123
  inputBox := box123
  outputBox := box124
  tubeBox := ![![⟨(288272991663925 : ℚ) / 1152921504606846976, (343373915759391 : ℚ) / 1152921504606846976⟩, ⟨(134264763921957 : ℚ) / 1152921504606846976, (49156775695833 : ℚ) / 288230376151711744⟩, ⟨(-438631940494077 : ℚ) / 1152921504606846976, (-193228188641591 : ℚ) / 576460752303423488⟩], ![⟨(1185565761838357 : ℚ) / 1152921504606846976, (716045074677733 : ℚ) / 576460752303423488⟩, ⟨(637300205044665 : ℚ) / 1152921504606846976, (453667411527459 : ℚ) / 576460752303423488⟩, ⟨(-27979347852013 : ℚ) / 18014398509481984, (-1536367977484461 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step123_accepted : step123.check = true := by
  apply step123.check_of_parts ABCFlow.Leg4Trace.Q3.step123_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q3
