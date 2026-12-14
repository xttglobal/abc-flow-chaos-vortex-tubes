/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState65
import ABCFlow.Leg8Data.Q1TangentState64
import ABCFlow.Leg8Trace.Q1Step64

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step64 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step64
  inputBox := box64
  outputBox := box65
  tubeBox := ![![⟨(329799123790407 : ℚ) / 576460752303423488, (177009075600419 : ℚ) / 288230376151711744⟩, ⟨(-335447101161401 : ℚ) / 576460752303423488, (-314723746538609 : ℚ) / 576460752303423488⟩, ⟨(473532374988677 : ℚ) / 1152921504606846976, (262198556934037 : ℚ) / 576460752303423488⟩], ![⟨(3331263375210643 : ℚ) / 1152921504606846976, (3612543866418541 : ℚ) / 1152921504606846976⟩, ⟨(-1914534394163897 : ℚ) / 576460752303423488, (-3572810412070965 : ℚ) / 1152921504606846976⟩, ⟨(342668291303815 : ℚ) / 144115188075855872, (2983676218051469 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step64_accepted : step64.check = true := by
  apply step64.check_of_parts ABCFlow.Leg8Trace.Q1.step64_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1
