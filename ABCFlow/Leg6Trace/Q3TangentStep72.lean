/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState73
import ABCFlow.Leg6Data.Q3TangentState72
import ABCFlow.Leg6Trace.Q3Step72

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step72 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step72
  inputBox := box72
  outputBox := box73
  tubeBox := ![![⟨(-78866226072655 : ℚ) / 1152921504606846976, (-67692569118955 : ℚ) / 1152921504606846976⟩, ⟨(-105007188199541 : ℚ) / 1152921504606846976, (-5888158402211 : ℚ) / 72057594037927936⟩, ⟨(34990073216021 : ℚ) / 1152921504606846976, (48504944963017 : ℚ) / 1152921504606846976⟩], ![⟨(-679321525415343 : ℚ) / 1152921504606846976, (-574385939982585 : ℚ) / 1152921504606846976⟩, ⟨(-71837473758127 : ℚ) / 72057594037927936, (-527276887045223 : ℚ) / 576460752303423488⟩, ⟨(243883189889293 : ℚ) / 1152921504606846976, (390511888392583 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step72_accepted : step72.check = true := by
  apply step72.check_of_parts ABCFlow.Leg6Trace.Q3.step72_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
