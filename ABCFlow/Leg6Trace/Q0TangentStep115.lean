/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState116
import ABCFlow.Leg6Data.Q0TangentState115
import ABCFlow.Leg6Trace.Q0Step115

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step115 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step115
  inputBox := box115
  outputBox := box116
  tubeBox := ![![⟨(-574166940121801 : ℚ) / 1152921504606846976, (-248017952788865 : ℚ) / 576460752303423488⟩, ⟨(368802443838251 : ℚ) / 1152921504606846976, (442547226879817 : ℚ) / 1152921504606846976⟩, ⟨(-445665782871851 : ℚ) / 1152921504606846976, (-193705617110697 : ℚ) / 576460752303423488⟩], ![⟨(2154811796751327 : ℚ) / 1152921504606846976, (1257407608997211 : ℚ) / 576460752303423488⟩, ⟨(-339998002581201 : ℚ) / 144115188075855872, (-2394524183216625 : ℚ) / 1152921504606846976⟩, ⟨(1345411687995867 : ℚ) / 1152921504606846976, (846076429015861 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step115_accepted : step115.check = true := by
  apply step115.check_of_parts ABCFlow.Leg6Trace.Q0.step115_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
