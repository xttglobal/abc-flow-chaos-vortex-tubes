/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState98
import ABCFlow.Leg2Data.Q1TangentState97
import ABCFlow.Leg2Trace.Q1Step97

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step97 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step97
  inputBox := box97
  outputBox := box98
  tubeBox := ![![⟨(-239037360241141 : ℚ) / 1152921504606846976, (-56991581974427 : ℚ) / 288230376151711744⟩, ⟨(-1124613050202143 : ℚ) / 1152921504606846976, (-34375819360737 : ℚ) / 36028797018963968⟩, ⟨(-1171930967757209 : ℚ) / 1152921504606846976, (-1149932825798173 : ℚ) / 1152921504606846976⟩], ![⟨(-859653887728077 : ℚ) / 1152921504606846976, (-12940093594165 : ℚ) / 18014398509481984⟩, ⟨(-543079243732619 : ℚ) / 144115188075855872, (-4226273467420503 : ℚ) / 1152921504606846976⟩, ⟨(-4398587674012101 : ℚ) / 1152921504606846976, (-2143121151273105 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step97_accepted : step97.check = true := by
  apply step97.check_of_parts ABCFlow.Leg2Trace.Q1.step97_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1
