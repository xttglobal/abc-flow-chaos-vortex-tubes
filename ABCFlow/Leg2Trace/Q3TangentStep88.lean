/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState89
import ABCFlow.Leg2Data.Q3TangentState88
import ABCFlow.Leg2Trace.Q3Step88

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step88 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step88
  inputBox := box88
  outputBox := box89
  tubeBox := ![![⟨(-24894740613531 : ℚ) / 1152921504606846976, (2143844095647 : ℚ) / 1152921504606846976⟩, ⟨(-588582438081351 : ℚ) / 1152921504606846976, (-258024317612561 : ℚ) / 576460752303423488⟩, ⟨(-631291837088105 : ℚ) / 1152921504606846976, (-281090719419899 : ℚ) / 576460752303423488⟩], ![⟨(-41277611852213 : ℚ) / 288230376151711744, (-65218106573953 : ℚ) / 1152921504606846976⟩, ⟨(-2349389964735567 : ℚ) / 1152921504606846976, (-2065322406414495 : ℚ) / 1152921504606846976⟩, ⟨(-288999270931923 : ℚ) / 144115188075855872, (-506830555854493 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step88_accepted : step88.check = true := by
  apply step88.check_of_parts ABCFlow.Leg2Trace.Q3.step88_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3
