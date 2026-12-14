/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1TangentState41
import ABCFlow.Leg6Data.Q1TangentState40
import ABCFlow.Leg6Trace.Q1Step40

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def step40 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q1.step40
  inputBox := box40
  outputBox := box41
  tubeBox := ![![⟨(15498911179545 : ℚ) / 1152921504606846976, (16014797012589 : ℚ) / 1152921504606846976⟩, ⟨(-25811188367831 : ℚ) / 1152921504606846976, (-12169704763207 : ℚ) / 576460752303423488⟩, ⟨(372953501219 : ℚ) / 144115188075855872, (5179521974671 : ℚ) / 1152921504606846976⟩], ![⟨(125902907309875 : ℚ) / 1152921504606846976, (152600516980841 : ℚ) / 1152921504606846976⟩, ⟨(297287907738029 : ℚ) / 1152921504606846976, (375631151108561 : ℚ) / 1152921504606846976⟩, ⟨(329247672792905 : ℚ) / 576460752303423488, (717696848007039 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step40_accepted : step40.check = true := by
  apply step40.check_of_parts ABCFlow.Leg6Trace.Q1.step40_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q1
