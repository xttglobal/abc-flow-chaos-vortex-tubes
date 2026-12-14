/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState88
import ABCFlow.Leg8Data.Q1TangentState87
import ABCFlow.Leg8Trace.Q1Step87

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step87 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step87
  inputBox := box87
  outputBox := box88
  tubeBox := ![![⟨(1793889686009 : ℚ) / 576460752303423488, (31102417501807 : ℚ) / 1152921504606846976⟩, ⟨(-294935172228825 : ℚ) / 576460752303423488, (-516845210847099 : ℚ) / 1152921504606846976⟩, ⟨(-160741911454549 : ℚ) / 288230376151711744, (-572318648743459 : ℚ) / 1152921504606846976⟩], ![⟨(-31936049750637 : ℚ) / 576460752303423488, (13633598303289 : ℚ) / 576460752303423488⟩, ⟨(-517289969710387 : ℚ) / 288230376151711744, (-1821496307658967 : ℚ) / 1152921504606846976⟩, ⟨(-2029186163556607 : ℚ) / 1152921504606846976, (-221751442881287 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step87_accepted : step87.check = true := by
  apply step87.check_of_parts ABCFlow.Leg8Trace.Q1.step87_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1
