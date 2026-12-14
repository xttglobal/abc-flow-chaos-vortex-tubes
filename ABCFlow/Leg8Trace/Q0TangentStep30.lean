/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState31
import ABCFlow.Leg8Data.Q0TangentState30
import ABCFlow.Leg8Trace.Q0Step30

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step30 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step30
  inputBox := box30
  outputBox := box31
  tubeBox := ![![⟨(9523785316251 : ℚ) / 1152921504606846976, (10912448274665 : ℚ) / 1152921504606846976⟩, ⟨(-3507042935137 : ℚ) / 1152921504606846976, (-2771492575463 : ℚ) / 1152921504606846976⟩, ⟨(3809711372775 : ℚ) / 576460752303423488, (2127377251115 : ℚ) / 288230376151711744⟩], ![⟨(12461890689153 : ℚ) / 1152921504606846976, (21678800117927 : ℚ) / 1152921504606846976⟩, ⟨(-766465813980607 : ℚ) / 1152921504606846976, (-749440896898755 : ℚ) / 1152921504606846976⟩, ⟨(-347691705778291 : ℚ) / 576460752303423488, (-2674105100859 : ℚ) / 4503599627370496⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step30_accepted : step30.check = true := by
  apply step30.check_of_parts ABCFlow.Leg8Trace.Q0.step30_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0
