/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState119
import ABCFlow.Leg7Data.Q0TangentState118
import ABCFlow.Leg7Trace.Q0Step118

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step118 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step118
  inputBox := box118
  outputBox := box119
  tubeBox := ![![⟨(155550630378845 : ℚ) / 1152921504606846976, (93718365940543 : ℚ) / 576460752303423488⟩, ⟨(-35662249647523 : ℚ) / 576460752303423488, (-24287957432899 : ℚ) / 1152921504606846976⟩, ⟨(-324364955562763 : ℚ) / 1152921504606846976, (-154282755571955 : ℚ) / 576460752303423488⟩], ![⟨(346205011469009 : ℚ) / 576460752303423488, (104348553269071 : ℚ) / 144115188075855872⟩, ⟨(-173879157093549 : ℚ) / 1152921504606846976, (3537049029205 : ℚ) / 144115188075855872⟩, ⟨(-160074266562791 : ℚ) / 144115188075855872, (-1180190638287309 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step118_accepted : step118.check = true := by
  apply step118.check_of_parts ABCFlow.Leg7Trace.Q0.step118_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0
