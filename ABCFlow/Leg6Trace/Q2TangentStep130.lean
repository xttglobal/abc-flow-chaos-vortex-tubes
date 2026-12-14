/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState131
import ABCFlow.Leg6Data.Q2TangentState130
import ABCFlow.Leg6Trace.Q2Step130

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step130 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step130
  inputBox := box130
  outputBox := box131
  tubeBox := ![![⟨(-304640295994873 : ℚ) / 576460752303423488, (-531842350753477 : ℚ) / 1152921504606846976⟩, ⟨(497391995651385 : ℚ) / 1152921504606846976, (568999573520515 : ℚ) / 1152921504606846976⟩, ⟨(-276947488801453 : ℚ) / 1152921504606846976, (-46555412049335 : ℚ) / 288230376151711744⟩], ![⟨(1006434525211469 : ℚ) / 576460752303423488, (1203938550580851 : ℚ) / 576460752303423488⟩, ⟨(-44193053508873 : ℚ) / 18014398509481984, (-608230398098779 : ℚ) / 288230376151711744⟩, ⟨(744247572335925 : ℚ) / 576460752303423488, (935077683716683 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step130_accepted : step130.check = true := by
  apply step130.check_of_parts ABCFlow.Leg6Trace.Q2.step130_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
