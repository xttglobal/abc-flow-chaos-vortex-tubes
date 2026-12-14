/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState66
import ABCFlow.Leg3Data.Q1TangentState65
import ABCFlow.Leg3Trace.Q1Step65

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step65 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step65
  inputBox := box65
  outputBox := box66
  tubeBox := ![![⟨(497450061368305 : ℚ) / 1152921504606846976, (136295864093029 : ℚ) / 288230376151711744⟩, ⟨(-520565535683051 : ℚ) / 1152921504606846976, (-477450362780951 : ℚ) / 1152921504606846976⟩, ⟨(343033276438249 : ℚ) / 1152921504606846976, (393198908535387 : ℚ) / 1152921504606846976⟩], ![⟨(2993409590783309 : ℚ) / 1152921504606846976, (103819926590235 : ℚ) / 36028797018963968⟩, ⟨(-3559614821443773 : ℚ) / 1152921504606846976, (-3246550091351345 : ℚ) / 1152921504606846976⟩, ⟨(2443763808605261 : ℚ) / 1152921504606846976, (1370251574040519 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step65_accepted : step65.check = true := by
  apply step65.check_of_parts ABCFlow.Leg3Trace.Q1.step65_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1
