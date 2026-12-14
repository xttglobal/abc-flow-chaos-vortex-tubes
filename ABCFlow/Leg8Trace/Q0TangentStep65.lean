/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState66
import ABCFlow.Leg8Data.Q0TangentState65
import ABCFlow.Leg8Trace.Q0Step65

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step65 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step65
  inputBox := box65
  outputBox := box66
  tubeBox := ![![⟨(604487645661121 : ℚ) / 1152921504606846976, (662825193754987 : ℚ) / 1152921504606846976⟩, ⟨(-632604943118233 : ℚ) / 1152921504606846976, (-289948321293231 : ℚ) / 576460752303423488⟩, ⟨(415090975722967 : ℚ) / 1152921504606846976, (476391521302625 : ℚ) / 1152921504606846976⟩], ![⟨(1507410961658127 : ℚ) / 576460752303423488, (3347828171872723 : ℚ) / 1152921504606846976⟩, ⟨(-3588922423257889 : ℚ) / 1152921504606846976, (-3271891853328103 : ℚ) / 1152921504606846976⟩, ⟨(2455539433861819 : ℚ) / 1152921504606846976, (1377913292859017 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step65_accepted : step65.check = true := by
  apply step65.check_of_parts ABCFlow.Leg8Trace.Q0.step65_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0
