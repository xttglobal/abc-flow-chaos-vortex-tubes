/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState128
import ABCFlow.Leg2Data.Q2TangentState127
import ABCFlow.Leg2Trace.Q2Step127

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step127 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step127
  inputBox := box127
  outputBox := box128
  tubeBox := ![![⟨(558454101823271 : ℚ) / 1152921504606846976, (572044423501807 : ℚ) / 1152921504606846976⟩, ⟨(432397569325081 : ℚ) / 1152921504606846976, (444219226832911 : ℚ) / 1152921504606846976⟩, ⟨(-641904646009683 : ℚ) / 1152921504606846976, (-627509342506985 : ℚ) / 1152921504606846976⟩], ![⟨(1310811458169869 : ℚ) / 576460752303423488, (2715564929809261 : ℚ) / 1152921504606846976⟩, ⟨(1065049086478217 : ℚ) / 576460752303423488, (552554467999649 : ℚ) / 288230376151711744⟩, ⟨(-3062499213352451 : ℚ) / 1152921504606846976, (-2961330212213579 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step127_accepted : step127.check = true := by
  apply step127.check_of_parts ABCFlow.Leg2Trace.Q2.step127_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2
