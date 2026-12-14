/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState121
import ABCFlow.Leg8Data.Q0TangentState120
import ABCFlow.Leg8Trace.Q0Step120

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step120 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step120
  inputBox := box120
  outputBox := box121
  tubeBox := ![![⟨(118693021699583 : ℚ) / 576460752303423488, (141630692088507 : ℚ) / 576460752303423488⟩, ⟨(31232633603965 : ℚ) / 576460752303423488, (58897538364413 : ℚ) / 576460752303423488⟩, ⟨(-192395637913397 : ℚ) / 576460752303423488, (-344812498562951 : ℚ) / 1152921504606846976⟩], ![⟨(981338181844415 : ℚ) / 1152921504606846976, (1180371158166829 : ℚ) / 1152921504606846976⟩, ⟨(91031191672901 : ℚ) / 288230376151711744, (297904662465699 : ℚ) / 576460752303423488⟩, ⟨(-1533746052593149 : ℚ) / 1152921504606846976, (-1337745319982597 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step120_accepted : step120.check = true := by
  apply step120.check_of_parts ABCFlow.Leg8Trace.Q0.step120_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0
