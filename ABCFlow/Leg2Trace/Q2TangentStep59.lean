/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState60
import ABCFlow.Leg2Data.Q2TangentState59
import ABCFlow.Leg2Trace.Q2Step59

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step59 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step59
  inputBox := box59
  outputBox := box60
  tubeBox := ![![⟨(282259684934049 : ℚ) / 576460752303423488, (308124179035681 : ℚ) / 576460752303423488⟩, ⟨(-558128081080963 : ℚ) / 1152921504606846976, (-504466399505785 : ℚ) / 1152921504606846976⟩, ⟨(217704151927369 : ℚ) / 576460752303423488, (476410038177017 : ℚ) / 1152921504606846976⟩], ![⟨(831987353109517 : ℚ) / 288230376151711744, (455517310377635 : ℚ) / 144115188075855872⟩, ⟨(-3730254500463309 : ℚ) / 1152921504606846976, (-1703134330372729 : ℚ) / 576460752303423488⟩, ⟨(655928523900365 : ℚ) / 288230376151711744, (2926137633567451 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step59_accepted : step59.check = true := by
  apply step59.check_of_parts ABCFlow.Leg2Trace.Q2.step59_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2
