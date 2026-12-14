/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState94
import ABCFlow.Leg2Data.Q2TangentState93
import ABCFlow.Leg2Trace.Q2Step93

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step93 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step93
  inputBox := box93
  outputBox := box94
  tubeBox := ![![⟨(-181438096889933 : ℚ) / 1152921504606846976, (-147910359415123 : ℚ) / 1152921504606846976⟩, ⟨(-507333845207699 : ℚ) / 576460752303423488, (-461422363424061 : ℚ) / 576460752303423488⟩, ⟨(-1045003248095389 : ℚ) / 1152921504606846976, (-119336532603441 : ℚ) / 144115188075855872⟩], ![⟨(-708308265779473 : ℚ) / 1152921504606846976, (-590191938752039 : ℚ) / 1152921504606846976⟩, ⟨(-987093281618635 : ℚ) / 288230376151711744, (-3580603659228657 : ℚ) / 1152921504606846976⟩, ⟨(-3913107524365347 : ℚ) / 1152921504606846976, (-3541640955410701 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step93_accepted : step93.check = true := by
  apply step93.check_of_parts ABCFlow.Leg2Trace.Q2.step93_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2
