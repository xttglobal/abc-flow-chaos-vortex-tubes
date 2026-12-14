/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState41
import ABCFlow.Leg8Data.Q3TangentState40
import ABCFlow.Leg8Trace.Q3Step40

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step40 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step40
  inputBox := box40
  outputBox := box41
  tubeBox := ![![⟨(40113702017357 : ℚ) / 1152921504606846976, (46754144044317 : ℚ) / 1152921504606846976⟩, ⟨(-27329429236723 : ℚ) / 1152921504606846976, (-22564096159481 : ℚ) / 1152921504606846976⟩, ⟨(6857249875659 : ℚ) / 288230376151711744, (31932329672077 : ℚ) / 1152921504606846976⟩], ![⟨(89906054723045 : ℚ) / 576460752303423488, (214687145907189 : ℚ) / 1152921504606846976⟩, ⟨(-411551223491569 : ℚ) / 576460752303423488, (-816252746687419 : ℚ) / 1152921504606846976⟩, ⟨(-68051306007173 : ℚ) / 144115188075855872, (-498865670511031 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step40_accepted : step40.check = true := by
  apply step40.check_of_parts ABCFlow.Leg8Trace.Q3.step40_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3
