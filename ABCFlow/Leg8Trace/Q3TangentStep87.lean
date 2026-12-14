/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState88
import ABCFlow.Leg8Data.Q3TangentState87
import ABCFlow.Leg8Trace.Q3Step87

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step87 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step87
  inputBox := box87
  outputBox := box88
  tubeBox := ![![⟨(4100013468179 : ℚ) / 1152921504606846976, (31607482628725 : ℚ) / 1152921504606846976⟩, ⟨(-589599298149781 : ℚ) / 1152921504606846976, (-516606591374699 : ℚ) / 1152921504606846976⟩, ⟨(-321417889806007 : ℚ) / 576460752303423488, (-71524054850963 : ℚ) / 144115188075855872⟩], ![⟨(-3893166052415 : ℚ) / 72057594037927936, (29635376496667 : ℚ) / 1152921504606846976⟩, ⟨(-2084645459376831 : ℚ) / 1152921504606846976, (-917550801039183 : ℚ) / 576460752303423488⟩, ⟨(-2045970858450225 : ℚ) / 1152921504606846976, (-1788831884310033 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step87_accepted : step87.check = true := by
  apply step87.check_of_parts ABCFlow.Leg8Trace.Q3.step87_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3
