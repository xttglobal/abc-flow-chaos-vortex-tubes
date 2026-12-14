/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState85
import ABCFlow.Leg4Data.Q0TangentState84
import ABCFlow.Leg4Trace.Q0Step84

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step84 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step84
  inputBox := box84
  outputBox := box85
  tubeBox := ![![⟨(90160002964499 : ℚ) / 1152921504606846976, (51512827920645 : ℚ) / 576460752303423488⟩, ⟨(-76787408977113 : ℚ) / 288230376151711744, (-275814423464459 : ℚ) / 1152921504606846976⟩, ⟨(-43653297596285 : ℚ) / 144115188075855872, (-309523766511607 : ℚ) / 1152921504606846976⟩], ![⟨(252847713341987 : ℚ) / 1152921504606846976, (154515954050185 : ℚ) / 576460752303423488⟩, ⟨(-1168965255406995 : ℚ) / 1152921504606846976, (-1068709272647565 : ℚ) / 1152921504606846976⟩, ⟨(-522268197517295 : ℚ) / 576460752303423488, (-890478780817879 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step84_accepted : step84.check = true := by
  apply step84.check_of_parts ABCFlow.Leg4Trace.Q0.step84_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0
