/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState102
import ABCFlow.Leg6Data.Q2TangentState101
import ABCFlow.Leg6Trace.Q2Step101

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step101 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step101
  inputBox := box101
  outputBox := box102
  tubeBox := ![![⟨(-67347018606161 : ℚ) / 1152921504606846976, (-57878963350535 : ℚ) / 1152921504606846976⟩, ⟨(-6678001296943 : ℚ) / 288230376151711744, (-18127162043293 : ℚ) / 1152921504606846976⟩, ⟨(-49937691447923 : ℚ) / 576460752303423488, (-47704994456377 : ℚ) / 576460752303423488⟩], ![⟨(111292959152141 : ℚ) / 576460752303423488, (264640069519165 : ℚ) / 1152921504606846976⟩, ⟨(-545247023522043 : ℚ) / 576460752303423488, (-1082540925617793 : ℚ) / 1152921504606846976⟩, ⟨(-384777186581363 : ℚ) / 576460752303423488, (-710454397373075 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step101_accepted : step101.check = true := by
  apply step101.check_of_parts ABCFlow.Leg6Trace.Q2.step101_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
