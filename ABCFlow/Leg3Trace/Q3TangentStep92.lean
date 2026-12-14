/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q3TangentState93
import ABCFlow.Leg3Data.Q3TangentState92
import ABCFlow.Leg3Trace.Q3Step92

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q3

def step92 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q3.step92
  inputBox := box92
  outputBox := box93
  tubeBox := ![![⟨(-137142777934129 : ℚ) / 1152921504606846976, (-26336903183267 : ℚ) / 288230376151711744⟩, ⟨(-108811722558989 : ℚ) / 144115188075855872, (-783308783679371 : ℚ) / 1152921504606846976⟩, ⟨(-449664529669259 : ℚ) / 576460752303423488, (-814269473320209 : ℚ) / 1152921504606846976⟩], ![⟨(-292683672791251 : ℚ) / 576460752303423488, (-465652014697873 : ℚ) / 1152921504606846976⟩, ⟨(-3587947724093433 : ℚ) / 1152921504606846976, (-3221314655630657 : ℚ) / 1152921504606846976⟩, ⟨(-1772491692359913 : ℚ) / 576460752303423488, (-1588464331330697 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step92_accepted : step92.check = true := by
  apply step92.check_of_parts ABCFlow.Leg3Trace.Q3.step92_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q3
