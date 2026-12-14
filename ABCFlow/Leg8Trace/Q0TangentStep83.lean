/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState84
import ABCFlow.Leg8Data.Q0TangentState83
import ABCFlow.Leg8Trace.Q0Step83

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step83 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step83
  inputBox := box83
  outputBox := box84
  tubeBox := ![![⟨(45716542430811 : ℚ) / 576460752303423488, (107789986992143 : ℚ) / 1152921504606846976⟩, ⟨(-357213441524845 : ℚ) / 1152921504606846976, (-319310117345583 : ℚ) / 1152921504606846976⟩, ⟨(-406257621909055 : ℚ) / 1152921504606846976, (-360597989649625 : ℚ) / 1152921504606846976⟩], ![⟨(117058543153787 : ℚ) / 576460752303423488, (299468886841673 : ℚ) / 1152921504606846976⟩, ⟨(-1322096932290869 : ℚ) / 1152921504606846976, (-1202491999571881 : ℚ) / 1152921504606846976⟩, ⟨(-598845468849443 : ℚ) / 576460752303423488, (-1027130617194509 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step83_accepted : step83.check = true := by
  apply step83.check_of_parts ABCFlow.Leg8Trace.Q0.step83_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0
