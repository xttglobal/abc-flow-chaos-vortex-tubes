/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState27
import ABCFlow.Leg8Data.Q1TangentState26
import ABCFlow.Leg8Trace.Q1Step26

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step26 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step26
  inputBox := box26
  outputBox := box27
  tubeBox := ![![⟨(5636607242497 : ℚ) / 1152921504606846976, (3205318536573 : ℚ) / 576460752303423488⟩, ⟨(-654998425619 : ℚ) / 576460752303423488, (-1007424266007 : ℚ) / 1152921504606846976⟩, ⟨(628875460005 : ℚ) / 144115188075855872, (5564920895229 : ℚ) / 1152921504606846976⟩], ![⟨(-19376408446249 : ℚ) / 1152921504606846976, (-11520223741225 : ℚ) / 1152921504606846976⟩, ⟨(-696212577034089 : ℚ) / 1152921504606846976, (-671780820870611 : ℚ) / 1152921504606846976⟩, ⟨(-323851417627573 : ℚ) / 576460752303423488, (-313091356077641 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step26_accepted : step26.check = true := by
  apply step26.check_of_parts ABCFlow.Leg8Trace.Q1.step26_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1
