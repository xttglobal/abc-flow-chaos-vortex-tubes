/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState27
import ABCFlow.Leg2Data.Q1TangentState26
import ABCFlow.Leg2Trace.Q1Step26

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step26 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step26
  inputBox := box26
  outputBox := box27
  tubeBox := ![![⟨(4945407324379 : ℚ) / 1152921504606846976, (1406418579963 : ℚ) / 288230376151711744⟩, ⟨(-288344574171 : ℚ) / 288230376151711744, (-886005686067 : ℚ) / 1152921504606846976⟩, ⟨(1103662689199 : ℚ) / 288230376151711744, (4883570431461 : ℚ) / 1152921504606846976⟩], ![⟨(-19390241738363 : ℚ) / 1152921504606846976, (-5761172618157 : ℚ) / 576460752303423488⟩, ⟨(-86578031542303 : ℚ) / 144115188075855872, (-668584856054783 : ℚ) / 1152921504606846976⟩, ⟨(-321877403575305 : ℚ) / 576460752303423488, (-311305110222443 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step26_accepted : step26.check = true := by
  apply step26.check_of_parts ABCFlow.Leg2Trace.Q1.step26_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1
