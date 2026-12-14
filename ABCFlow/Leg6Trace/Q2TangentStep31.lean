/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState32
import ABCFlow.Leg6Data.Q2TangentState31
import ABCFlow.Leg6Trace.Q2Step31

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step31 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step31
  inputBox := box31
  outputBox := box32
  tubeBox := ![![⟨(3215230203181 : ℚ) / 576460752303423488, (9235686138553 : ℚ) / 1152921504606846976⟩, ⟨(-10569051363895 : ℚ) / 288230376151711744, (-41208152244221 : ℚ) / 1152921504606846976⟩, ⟨(-9436012689019 : ℚ) / 576460752303423488, (-17279201042127 : ℚ) / 1152921504606846976⟩], ![⟨(-245122993980869 : ℚ) / 1152921504606846976, (-204412119208859 : ℚ) / 1152921504606846976⟩, ⟨(1083209512340823 : ℚ) / 1152921504606846976, (1127485429669865 : ℚ) / 1152921504606846976⟩, ⟨(655665472656879 : ℚ) / 576460752303423488, (338231998962759 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step31_accepted : step31.check = true := by
  apply step31.check_of_parts ABCFlow.Leg6Trace.Q2.step31_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
