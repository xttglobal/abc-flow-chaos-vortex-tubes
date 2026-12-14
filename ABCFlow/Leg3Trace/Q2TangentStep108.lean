/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState109
import ABCFlow.Leg3Data.Q2TangentState108
import ABCFlow.Leg3Trace.Q2Step108

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step108 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step108
  inputBox := box108
  outputBox := box109
  tubeBox := ![![⟨(-22372217278109 : ℚ) / 1152921504606846976, (-439937582151 : ℚ) / 288230376151711744⟩, ⟨(-380376373189417 : ℚ) / 1152921504606846976, (-162273032090429 : ℚ) / 576460752303423488⟩, ⟨(-429923890726765 : ℚ) / 1152921504606846976, (-93577488357237 : ℚ) / 288230376151711744⟩], ![⟨(20760560975999 : ℚ) / 1152921504606846976, (106446280531625 : ℚ) / 1152921504606846976⟩, ⟨(-1564633809106575 : ℚ) / 1152921504606846976, (-41397695962367 : ℚ) / 36028797018963968⟩, ⟨(-860177380178833 : ℚ) / 576460752303423488, (-746821896229401 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step108_accepted : step108.check = true := by
  apply step108.check_of_parts ABCFlow.Leg3Trace.Q2.step108_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2
