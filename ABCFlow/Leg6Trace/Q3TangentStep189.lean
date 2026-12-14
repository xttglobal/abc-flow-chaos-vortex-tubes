/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState190
import ABCFlow.Leg6Data.Q3TangentState189
import ABCFlow.Leg6Trace.Q3Step189

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step189 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step189
  inputBox := box189
  outputBox := box190
  tubeBox := ![![⟨(-228631843141253 : ℚ) / 288230376151711744, (-860723654437077 : ℚ) / 1152921504606846976⟩, ⟨(-352151706939609 : ℚ) / 576460752303423488, (-329470595686679 : ℚ) / 576460752303423488⟩, ⟨(474412924251401 : ℚ) / 576460752303423488, (1007880065929001 : ℚ) / 1152921504606846976⟩], ![⟨(1362812006085133 : ℚ) / 576460752303423488, (93745207409973 : ℚ) / 36028797018963968⟩, ⟨(547911540040113 : ℚ) / 288230376151711744, (2420662126745867 : ℚ) / 1152921504606846976⟩, ⟨(-3277425054624159 : ℚ) / 1152921504606846976, (-371838223292067 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step189_accepted : step189.check = true := by
  apply step189.check_of_parts ABCFlow.Leg6Trace.Q3.step189_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
