/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState119
import ABCFlow.Leg6Data.Q0TangentState118
import ABCFlow.Leg6Trace.Q0Step118

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step118 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step118
  inputBox := box118
  outputBox := box119
  tubeBox := ![![⟨(-827362417476937 : ℚ) / 1152921504606846976, (-737099989240597 : ℚ) / 1152921504606846976⟩, ⟨(602302523209829 : ℚ) / 1152921504606846976, (43283321168709 : ℚ) / 72057594037927936⟩, ⟨(-635134063224425 : ℚ) / 1152921504606846976, (-567127863506447 : ℚ) / 1152921504606846976⟩], ![⟨(808661897996901 : ℚ) / 288230376151711744, (1827000183423551 : ℚ) / 576460752303423488⟩, ⟨(-3820507202083773 : ℚ) / 1152921504606846976, (-1704864505054923 : ℚ) / 576460752303423488⟩, ⟨(2401056589474989 : ℚ) / 1152921504606846976, (1401141029291305 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step118_accepted : step118.check = true := by
  apply step118.check_of_parts ABCFlow.Leg6Trace.Q0.step118_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
