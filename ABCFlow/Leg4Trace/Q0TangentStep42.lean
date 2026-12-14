/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState43
import ABCFlow.Leg4Data.Q0TangentState42
import ABCFlow.Leg4Trace.Q0Step42

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step42 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step42
  inputBox := box42
  outputBox := box43
  tubeBox := ![![⟨(21072250486325 : ℚ) / 576460752303423488, (49254612405273 : ℚ) / 1152921504606846976⟩, ⟨(-30856348092821 : ℚ) / 1152921504606846976, (-25555432852929 : ℚ) / 1152921504606846976⟩, ⟨(28941426759963 : ℚ) / 1152921504606846976, (2122151581627 : ℚ) / 72057594037927936⟩], ![⟨(201924337891195 : ℚ) / 1152921504606846976, (240877329307185 : ℚ) / 1152921504606846976⟩, ⟨(-396411535582473 : ℚ) / 576460752303423488, (-196266959443691 : ℚ) / 288230376151711744⟩, ⟨(-236985915513393 : ℚ) / 576460752303423488, (-420818235652303 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step42_accepted : step42.check = true := by
  apply step42.check_of_parts ABCFlow.Leg4Trace.Q0.step42_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0
