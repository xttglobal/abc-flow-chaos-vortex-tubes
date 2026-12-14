/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState125
import ABCFlow.Leg8Data.Q3TangentState124
import ABCFlow.Leg8Trace.Q3Step124

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step124 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step124
  inputBox := box124
  outputBox := box125
  tubeBox := ![![⟨(218594188319585 : ℚ) / 576460752303423488, (518165705517633 : ℚ) / 1152921504606846976⟩, ⟨(291616182810597 : ℚ) / 1152921504606846976, (373756468030113 : ℚ) / 1152921504606846976⟩, ⟨(-604446183097837 : ℚ) / 1152921504606846976, (-262046865039495 : ℚ) / 576460752303423488⟩], ![⟨(902579024214393 : ℚ) / 576460752303423488, (2165841840710825 : ℚ) / 1152921504606846976⟩, ⟨(1304003545630899 : ℚ) / 1152921504606846976, (1664037879991425 : ℚ) / 1152921504606846976⟩, ⟨(-1259575183193409 : ℚ) / 576460752303423488, (-1071748570967823 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step124_accepted : step124.check = true := by
  apply step124.check_of_parts ABCFlow.Leg8Trace.Q3.step124_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3
