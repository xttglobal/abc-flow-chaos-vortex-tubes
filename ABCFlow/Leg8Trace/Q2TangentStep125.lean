/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState126
import ABCFlow.Leg8Data.Q2TangentState125
import ABCFlow.Leg8Trace.Q2Step125

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step125 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step125
  inputBox := box125
  outputBox := box126
  tubeBox := ![![⟨(506632716033205 : ℚ) / 1152921504606846976, (149238668650935 : ℚ) / 288230376151711744⟩, ⟨(363679392904705 : ℚ) / 1152921504606846976, (452016691416631 : ℚ) / 1152921504606846976⟩, ⟨(-21256105209443 : ℚ) / 36028797018963968, (-590812251732941 : ℚ) / 1152921504606846976⟩], ![⟨(1042066959152075 : ℚ) / 576460752303423488, (2486968304372377 : ℚ) / 1152921504606846976⟩, ⟨(199527539654057 : ℚ) / 144115188075855872, (1985113319247303 : ℚ) / 1152921504606846976⟩, ⟨(-1419691032584449 : ℚ) / 576460752303423488, (-303000840713259 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step125_accepted : step125.check = true := by
  apply step125.check_of_parts ABCFlow.Leg8Trace.Q2.step125_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2
