/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState116
import ABCFlow.Leg3Data.Q0TangentState115
import ABCFlow.Leg3Trace.Q0Step115

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step115 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step115
  inputBox := box115
  outputBox := box116
  tubeBox := ![![⟨(10933527777109 : ℚ) / 144115188075855872, (106322033962685 : ℚ) / 1152921504606846976⟩, ⟨(-116950732277695 : ℚ) / 1152921504606846976, (-41620106386099 : ℚ) / 576460752303423488⟩, ⟨(-248874119518971 : ℚ) / 1152921504606846976, (-119258366175611 : ℚ) / 576460752303423488⟩], ![⟨(234527990779425 : ℚ) / 576460752303423488, (70048388891875 : ℚ) / 144115188075855872⟩, ⟨(-429776820167743 : ℚ) / 1152921504606846976, (-268878527194415 : ℚ) / 1152921504606846976⟩, ⟨(-533908101283905 : ℚ) / 576460752303423488, (-1032513457627227 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step115_accepted : step115.check = true := by
  apply step115.check_of_parts ABCFlow.Leg3Trace.Q0.step115_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0
