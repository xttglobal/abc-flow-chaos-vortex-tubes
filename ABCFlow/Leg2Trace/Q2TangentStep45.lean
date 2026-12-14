/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState46
import ABCFlow.Leg2Data.Q2TangentState45
import ABCFlow.Leg2Trace.Q2Step45

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step45 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step45
  inputBox := box45
  outputBox := box46
  tubeBox := ![![⟨(38325337070853 : ℚ) / 576460752303423488, (22450289051993 : ℚ) / 288230376151711744⟩, ⟨(-30720890160937 : ℚ) / 576460752303423488, (-12757645978121 : ℚ) / 288230376151711744⟩, ⟨(26626158160911 : ℚ) / 576460752303423488, (7860234929345 : ℚ) / 144115188075855872⟩], ![⟨(211640248912551 : ℚ) / 576460752303423488, (501791196075151 : ℚ) / 1152921504606846976⟩, ⟨(-231936496740765 : ℚ) / 288230376151711744, (-443532915136273 : ℚ) / 576460752303423488⟩, ⟨(-231569941609107 : ℚ) / 1152921504606846976, (-71388525490463 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step45_accepted : step45.check = true := by
  apply step45.check_of_parts ABCFlow.Leg2Trace.Q2.step45_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2
