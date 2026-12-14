/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState112
import ABCFlow.Leg3Data.Q3TangentState111
import ABCFlow.Leg3Trace.Q3Step111

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step111 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step111
  inputBox := box111
  outputBox := box112
  tubeBox := ![![⟨(14012572676903 : ℚ) / 576460752303423488, (44486670251271 : ℚ) / 1152921504606846976⟩, ⟨(-250913644457123 : ℚ) / 1152921504606846976, (-52486012867245 : ℚ) / 288230376151711744⟩, ⟨(-157757940181851 : ℚ) / 576460752303423488, (-141042634576899 : ℚ) / 576460752303423488⟩], ![⟨(112359660690547 : ℚ) / 576460752303423488, (73595927204791 : ℚ) / 288230376151711744⟩, ⟨(-256333307344479 : ℚ) / 288230376151711744, (-842877576596285 : ℚ) / 1152921504606846976⟩, ⟨(-1292825618332335 : ℚ) / 1152921504606846976, (-579416354223815 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step111_accepted : step111.check = true := by
  apply step111.check_of_parts ABCFlow.Leg3Trace.Q3.step111_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3
