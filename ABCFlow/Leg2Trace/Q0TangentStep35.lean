/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState36
import ABCFlow.Leg2Data.Q0TangentState35
import ABCFlow.Leg2Trace.Q0Step35

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step35 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step35
  inputBox := box35
  outputBox := box36
  tubeBox := ![![⟨(16821214238833 : ℚ) / 1152921504606846976, (19459670565855 : ℚ) / 1152921504606846976⟩, ⟨(-9089649054815 : ℚ) / 1152921504606846976, (-3699012259537 : ℚ) / 576460752303423488⟩, ⟨(3014306241033 : ℚ) / 288230376151711744, (13742103612063 : ℚ) / 1152921504606846976⟩], ![⟨(34512264406297 : ℚ) / 576460752303423488, (85419450865745 : ℚ) / 1152921504606846976⟩, ⟨(-199350760758243 : ℚ) / 288230376151711744, (-791537258441321 : ℚ) / 1152921504606846976⟩, ⟨(-335227455133865 : ℚ) / 576460752303423488, (-81713414752443 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step35_accepted : step35.check = true := by
  apply step35.check_of_parts ABCFlow.Leg2Trace.Q0.step35_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0
