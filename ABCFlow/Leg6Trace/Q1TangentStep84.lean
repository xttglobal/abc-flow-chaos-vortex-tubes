/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState85
import ABCFlow.Leg6Data.Q1TangentState84
import ABCFlow.Leg6Trace.Q1Step84

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step84 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step84
  inputBox := box84
  outputBox := box85
  tubeBox := ![![⟨(-2056574040489 : ℚ) / 144115188075855872, (-7546704749713 : ℚ) / 576460752303423488⟩, ⟨(-14839542071285 : ℚ) / 288230376151711744, (-29524352150587 : ℚ) / 576460752303423488⟩, ⟨(-12774647888063 : ℚ) / 288230376151711744, (-23264829572701 : ℚ) / 576460752303423488⟩], ![⟨(-65660883434091 : ℚ) / 1152921504606846976, (-11472245121193 : ℚ) / 288230376151711744⟩, ⟨(-893265863384223 : ℚ) / 1152921504606846976, (-218010176357035 : ℚ) / 288230376151711744⟩, ⟨(-729743280483989 : ℚ) / 1152921504606846976, (-676193188526547 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step84_accepted : step84.check = true := by
  apply step84.check_of_parts ABCFlow.Leg6Trace.Q1.step84_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
