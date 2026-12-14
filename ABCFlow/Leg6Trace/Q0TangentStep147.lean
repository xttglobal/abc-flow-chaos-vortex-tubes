/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState148
import ABCFlow.Leg6Data.Q0TangentState147
import ABCFlow.Leg6Trace.Q0Step147

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step147 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step147
  inputBox := box147
  outputBox := box148
  tubeBox := ![![⟨(-73322507361353 : ℚ) / 1152921504606846976, (-8654599707569 : ℚ) / 288230376151711744⟩, ⟨(360926885684897 : ℚ) / 576460752303423488, (827855253288599 : ℚ) / 1152921504606846976⟩, ⟨(408755341853911 : ℚ) / 576460752303423488, (460733003301069 : ℚ) / 576460752303423488⟩], ![⟨(-45261718301461 : ℚ) / 576460752303423488, (3841664145581 : ℚ) / 576460752303423488⟩, ⟨(-551336158115211 : ℚ) / 288230376151711744, (-1926380448969019 : ℚ) / 1152921504606846976⟩, ⟨(-504336178440971 : ℚ) / 288230376151711744, (-1718527956124215 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step147_accepted : step147.check = true := by
  apply step147.check_of_parts ABCFlow.Leg6Trace.Q0.step147_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
