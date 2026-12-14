/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState54
import ABCFlow.Leg3Data.Q1TangentState53
import ABCFlow.Leg3Trace.Q1Step53

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step53 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step53
  inputBox := box53
  outputBox := box54
  tubeBox := ![![⟨(62814397716755 : ℚ) / 288230376151711744, (145958076876671 : ℚ) / 576460752303423488⟩, ⟨(-29841218416575 : ℚ) / 144115188075855872, (-201479281444243 : ℚ) / 1152921504606846976⟩, ⟨(93972236112377 : ℚ) / 576460752303423488, (110104746005441 : ℚ) / 576460752303423488⟩], ![⟨(1536569634071669 : ℚ) / 1152921504606846976, (28058971209263 : ℚ) / 18014398509481984⟩, ⟨(-1923388810562367 : ℚ) / 1152921504606846976, (-848261723094991 : ℚ) / 576460752303423488⟩, ⟨(458374562804621 : ℚ) / 576460752303423488, (1164125769522021 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step53_accepted : step53.check = true := by
  apply step53.check_of_parts ABCFlow.Leg3Trace.Q1.step53_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1
