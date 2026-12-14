/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState136
import ABCFlow.Leg6Data.Q2TangentState135
import ABCFlow.Leg6Trace.Q2Step135

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step135 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step135
  inputBox := box135
  outputBox := box136
  tubeBox := ![![⟨(-177937996532467 : ℚ) / 576460752303423488, (-317209141925097 : ℚ) / 1152921504606846976⟩, ⟨(331671389494299 : ℚ) / 1152921504606846976, (358459326077911 : ℚ) / 1152921504606846976⟩, ⟨(77020490625 : ℚ) / 1125899906842624, (141380584038091 : ℚ) / 1152921504606846976⟩], ![⟨(929677306575059 : ℚ) / 1152921504606846976, (35395627951069 : ℚ) / 36028797018963968⟩, ⟨(-793628903351617 : ℚ) / 576460752303423488, (-1400746371955663 : ℚ) / 1152921504606846976⟩, ⟨(13437703712033 : ℚ) / 72057594037927936, (228096636597933 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step135_accepted : step135.check = true := by
  apply step135.check_of_parts ABCFlow.Leg6Trace.Q2.step135_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
