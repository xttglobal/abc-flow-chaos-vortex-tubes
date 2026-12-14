/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState17
import ABCFlow.Leg4Data.Q0TangentState16
import ABCFlow.Leg4Trace.Q0Step16

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step16 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step16
  inputBox := box16
  outputBox := box17
  tubeBox := ![![⟨(293247542321 : ℚ) / 288230376151711744, (5330945203 : ℚ) / 4503599627370496⟩, ⟨(-451947239593 : ℚ) / 1152921504606846976, (-91556649219 : ℚ) / 288230376151711744⟩, ⟨(1529204529617 : ℚ) / 1152921504606846976, (829186716551 : ℚ) / 576460752303423488⟩], ![⟨(-129681354036817 : ℚ) / 1152921504606846976, (-437744622963 : ℚ) / 4503599627370496⟩, ⟨(-431011024850485 : ℚ) / 1152921504606846976, (-403884240586249 : ℚ) / 1152921504606846976⟩, ⟨(-199803942325107 : ℚ) / 576460752303423488, (-186004843243987 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step16_accepted : step16.check = true := by
  apply step16.check_of_parts ABCFlow.Leg4Trace.Q0.step16_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0
