/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3TangentState13
import ABCFlow.Leg6Data.Q3TangentState12
import ABCFlow.Leg6Trace.Q3Step12

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def step12 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q3.step12
  inputBox := box12
  outputBox := box13
  tubeBox := ![![⟨(-16728787595465 : ℚ) / 1152921504606846976, (-8096359672359 : ℚ) / 576460752303423488⟩, ⟨(-15779402873081 : ℚ) / 1152921504606846976, (-7318318008631 : ℚ) / 576460752303423488⟩, ⟨(976496338777 : ℚ) / 1152921504606846976, (598954730187 : ℚ) / 576460752303423488⟩], ![⟨(-2329386016977 : ℚ) / 36028797018963968, (-63499363508921 : ℚ) / 1152921504606846976⟩, ⟨(163812839999439 : ℚ) / 1152921504606846976, (22486196371213 : ℚ) / 144115188075855872⟩, ⟨(49644113275831 : ℚ) / 288230376151711744, (226342790313645 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step12_accepted : step12.check = true := by
  apply step12.check_of_parts ABCFlow.Leg6Trace.Q3.step12_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q3
