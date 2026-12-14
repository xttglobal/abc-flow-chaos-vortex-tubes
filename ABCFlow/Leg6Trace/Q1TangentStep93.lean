/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState94
import ABCFlow.Leg6Data.Q1TangentState93
import ABCFlow.Leg6Trace.Q1Step93

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step93 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step93
  inputBox := box93
  outputBox := box94
  tubeBox := ![![⟨(-22814215275163 : ℚ) / 1152921504606846976, (-10206923857593 : ℚ) / 576460752303423488⟩, ⟨(-14628553816687 : ℚ) / 288230376151711744, (-7107126076865 : ℚ) / 144115188075855872⟩, ⟨(-77622793980571 : ℚ) / 1152921504606846976, (-75236535322547 : ℚ) / 1152921504606846976⟩], ![⟨(50677104624473 : ℚ) / 1152921504606846976, (64481285498873 : ℚ) / 1152921504606846976⟩, ⟨(-529914084916527 : ℚ) / 576460752303423488, (-522247307785675 : ℚ) / 576460752303423488⟩, ⟨(-950718447763211 : ℚ) / 1152921504606846976, (-58801350510477 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step93_accepted : step93.check = true := by
  apply step93.check_of_parts ABCFlow.Leg6Trace.Q1.step93_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
